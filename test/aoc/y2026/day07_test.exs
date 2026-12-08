defmodule Aoc.Y2026.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day07

  doctest Aoc.Y2026.Day07, import: true

  @input ~S"""
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  describe "to_equation/2" do
    test "absolute x" do
      input = "A is at 0,0"
      assert Day07.to_equation(input, :x) == {%{"A" => 1}, 0}
    end

    test "between x" do
      input = "M is between A and B"
      assert Day07.to_equation(input, :x) == {%{"M" => 2, "A" => -1, "B" => -1}, 0}
    end

    test "offset x" do
      input = "B is +4,+2 from M"
      assert Day07.to_equation(input, :x) == {%{"B" => 1, "M" => -1}, 4}
    end

    test "absolute y" do
      input = "A is at 0,0"
      assert Day07.to_equation(input, :y) == {%{"A" => 1}, 0}
    end

    test "between y" do
      input = "M is between A and B"
      assert Day07.to_equation(input, :y) == {%{"M" => 2, "A" => -1, "B" => -1}, 0}
    end

    test "offset y" do
      input = "B is +4,+2 from M"
      assert Day07.to_equation(input, :y) == {%{"B" => 1, "M" => -1}, 2}
    end
  end

  describe "equations/2" do
    test "x equations" do
      input = ~S"""
      A is at 0,0
      M is between A and B
      B is +4,+2 from M
      """

      assert Day07.equations(input, :x) == [
               {%{"A" => 1}, 0},
               {%{"M" => 2, "A" => -1, "B" => -1}, 0},
               {%{"B" => 1, "M" => -1}, 4}
             ]
    end

    test "y equations" do
      input = ~S"""
      A is at 0,0
      M is between A and B
      B is +4,+2 from M
      """

      assert Day07.equations(input, :y) == [
               {%{"A" => 1}, 0},
               {%{"M" => 2, "A" => -1, "B" => -1}, 0},
               {%{"B" => 1, "M" => -1}, 2}
             ]
    end
  end

  describe "to_instruction/1" do
    test "absolutes" do
      assert Day07.to_instruction("A is at 1,2") == {
               "A",
               {:at, {1, 2}}
             }
    end

    test "offsets (which also generate reverse offsets)" do
      assert Day07.to_instruction("B is +1,+2 from A") == [
               {"B", {:offset, "A", {1, 2}}},
               {"A", {:offset, "B", {-1, -2}}}
             ]

      assert Day07.to_instruction("B is -1,+2 from A") == [
               {"B", {:offset, "A", {-1, 2}}},
               {"A", {:offset, "B", {1, -2}}}
             ]

      assert Day07.to_instruction("B is +1,-2 from A") == [
               {"B", {:offset, "A", {1, -2}}},
               {"A", {:offset, "B", {-1, 2}}}
             ]

      assert Day07.to_instruction("B is -1,-2 from A") == [
               {"B", {:offset, "A", {-1, -2}}},
               {"A", {:offset, "B", {1, 2}}}
             ]
    end

    test "betweens (which also extrapolate additional instructions)" do
      assert Day07.to_instruction("C is between A and B") == [
               {"C", {:between, "A", "B"}},
               {"A", {:double, "B", "C"}},
               {"B", {:double, "A", "C"}}
             ]

      assert Day07.to_instruction("SOMETHING is between SOME and THING") == [
               {"SOMETHING", {:between, "SOME", "THING"}},
               {"SOME", {:double, "THING", "SOMETHING"}},
               {"THING", {:double, "SOME", "SOMETHING"}}
             ]
    end
  end

  describe "parse/1" do
    test "input parses" do
      assert Day07.parse(@input) == [
               {"A", {:at, {10606, 13707}}},
               {"B", {:offset, "A", {17, -161}}},
               {"A", {:offset, "B", {-17, 161}}},
               {"C", {:offset, "D", {-91, 60}}},
               {"D", {:offset, "C", {91, -60}}},
               {"E", {:at, {10379, 13888}}},
               {"G", {:offset, "H", {0, 0}}},
               {"H", {:offset, "G", {0, 0}}},
               {"SHOVEL", {:between, "F", "C"}},
               {"F", {:double, "C", "SHOVEL"}},
               {"C", {:double, "F", "SHOVEL"}},
               {"F", {:at, {9960, 13817}}},
               {"D", {:between, "E", "B"}},
               {"E", {:double, "B", "D"}},
               {"B", {:double, "E", "D"}}
             ]
    end
  end

  describe "eliminate/3" do
    test "adding works when the name's coefficients are already opposite" do
      # 2M − B = 0
      #  B − M = 4
      # ===========
      # M = 4
      assert Day07.eliminate(
               {%{"M" => 2, "B" => -1}, 0},
               {%{"B" => 1, "M" => -1}, 4},
               "B"
             ) == {%{"M" => 1}, 4}
    end

    test "scales each equation by the other's coefficient before cancelling" do
      # 2B + A = 7 and −3B + C = 1
      # −3 × first − 2 × second: −3A − 2C = −23
      assert Day07.eliminate(
               {%{"B" => 2, "A" => 1}, 7},
               {%{"B" => -3, "C" => 1}, 1},
               "B"
             ) == {%{"A" => -3, "C" => -2}, -23}
    end

    test "cancels when both coefficients have the same sign" do
      # 2B + A = 5 and 3B + C = 6
      # 3 × first − 2 × second: 3A − 2C = 3
      assert Day07.eliminate(
               {%{"B" => 2, "A" => 1}, 5},
               {%{"B" => 3, "C" => 1}, 6},
               "B"
             ) == {%{"A" => 3, "C" => -2}, 3}
    end

    test "drops any other name that cancels along the way" do
      # B + A + C = 3 and B + A = 1  →  C = 2
      assert Day07.eliminate(
               {%{"B" => 1, "A" => 1, "C" => 1}, 3},
               {%{"B" => 1, "A" => 1}, 1},
               "B"
             ) == {%{"C" => 1}, 2}
    end
  end

  describe "known_locations/1" do
    test "every location the example's instructions can reach" do
      known =
        @input
        |> Day07.parse()
        |> Day07.known_locations()

      assert known == %{
               # Given
               "A" => {10606, 13707},
               "E" => {10379, 13888},
               "F" => {9960, 13817},
               # The puzzle's walkthrough
               "B" => {10623, 13546},
               "D" => {10501, 13717},
               "C" => {10410, 13777},
               "SHOVEL" => {10185, 13797}
               # G and H are only defined by each other
             }
    end

    test "a location only found by working an offset backwards" do
      known =
        """
        A is +1,+1 from B
        A is at 1,1
        """
        |> Day07.parse()
        |> Day07.known_locations()

      assert known["B"] == {0, 0}
    end

    test "a location only found by doubling the offset to a midpoint" do
      known =
        """
        Z is between A and B
        A is at 0,0
        Z is at 1,1
        """
        |> Day07.parse()
        |> Day07.known_locations()

      assert known["B"] == {2, 2}
    end

    test "a known location with a complex cycle" do
      """
      A is at 0,0
      M is between A and B
      B is +4,+2 from M
      """
      |> Day07.parse()
    end
  end

  # Examples from https://adventofcode.com/2026/day/7
  describe "example 1" do
    test "part 1" do
      assert Day07.part1(@input) == "10185,13797"
    end

    test "part 2" do
      assert Day07.part2(@input) == ""
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day07.part1(Aoc.Input.read!(2026, 7)) == "18916,12073"
    end

    test "part 2" do
      assert Day07.part2(Aoc.Input.read!(2026, 7)) == ""
    end
  end
end
