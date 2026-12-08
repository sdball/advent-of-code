defmodule Aoc.Y2026.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day07

  doctest Aoc.Y2026.Day07, import: true

  describe "to_equation/2" do
    test "absolute x" do
      input = "A is at 0,0"
      assert Day07.to_equation(input, :x) == %{"A" => 1}
    end

    test "between x" do
      input = "M is between A and B"
      # between expressed with integers instead of fractions

      # M = (A + B) / 2
      # =================
      # 2M = (A + B)
      # =================
      # 2M - A - B = 0
      assert Day07.to_equation(input, :x) == %{"M" => 2, "A" => -1, "B" => -1}
    end

    test "offset x" do
      # offset expressed as an integer equation

      # B = M + 4
      # ==============
      # B - M = 4
      # ==============
      # B - M - 4 = 0
      input = "B is +4,+2 from M"
      assert Day07.to_equation(input, :x) == %{"B" => 1, "M" => -1, constant: -4}
    end

    test "absolute y" do
      input = "A is at 0,0"
      assert Day07.to_equation(input, :y) == %{"A" => 1}
    end

    test "between y" do
      input = "M is between A and B"
      assert Day07.to_equation(input, :y) == %{"M" => 2, "A" => -1, "B" => -1}
    end

    test "offset y" do
      input = "B is +4,+2 from M"
      assert Day07.to_equation(input, :y) == %{"B" => 1, "M" => -1, constant: -2}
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
               %{"A" => 1},
               %{"M" => 2, "A" => -1, "B" => -1},
               %{"B" => 1, "M" => -1, constant: -4}
             ]
    end

    test "y equations" do
      input = ~S"""
      A is at 0,0
      M is between A and B
      B is +4,+2 from M
      """

      assert Day07.equations(input, :y) == [
               %{"A" => 1},
               %{"M" => 2, "A" => -1, "B" => -1},
               %{"B" => 1, "M" => -1, constant: -2}
             ]
    end
  end

  describe "solve/2" do
    test "cycle input" do
      input = ~S"""
      A is at 0,0
      M is between A and B
      B is +4,+2 from M
      """

      assert input |> Day07.equations(:x) |> Day07.solve("B") == 8
      assert input |> Day07.equations(:y) |> Day07.solve("B") == 4
    end

    test "a location only found by working an offset backwards" do
      input = ~S"""
      A is +1,+1 from B
      A is at 1,1
      """

      assert input |> Day07.equations(:x) |> Day07.solve("B") == 0
      assert input |> Day07.equations(:y) |> Day07.solve("B") == 0
    end

    test "a location only found by doubling the offset to a midpoint" do
      input = ~S"""
      Z is between A and B
      A is at 0,0
      Z is at 1,1
      """

      assert input |> Day07.equations(:x) |> Day07.solve("B") == 2
      assert input |> Day07.equations(:y) |> Day07.solve("B") == 2
    end
  end

  # Comments write equations with the constant on the right, as usual.
  # The maps hold "sum = 0", so each :constant is the right side negated.
  describe "eliminate/3" do
    test "adding works when the name's coefficients are already opposite" do
      # 2M - B = 0
      # -M + B = 4
      # ============
      #      M = 4
      assert Day07.eliminate(
               %{"M" => 2, "B" => -1},
               %{"B" => 1, "M" => -1, constant: -4},
               "B"
             ) == %{"M" => 1, constant: -4}
    end

    test "scales each equation by the other's coefficient before adding" do
      #  2B + A = 7
      # -3B + C = 1
      # ========================
      #  2B + A - 7 = 0
      # -3B + C - 1 = 0
      # ========================
      # -3 * first equation
      # -2 * second equation
      # ========================
      # -6B - 3A + 21 = 0
      #  6B - 2C +  2 = 0
      # ========================
      # -3A - 2C + 23 = 0
      assert Day07.eliminate(
               %{"B" => 2, "A" => 1, constant: -7},
               %{"B" => -3, "C" => 1, constant: -1},
               "B"
             ) == %{"A" => -3, "C" => -2, constant: 23}
    end

    test "multiply second equation by negative coefficient of first before adding" do
      #   2B + A = 5
      #   3B + C = 6
      # =========================
      #   2B + A - 5 = 0
      #   3B + C - 6 = 0
      # =========================
      #   3 * first
      #  -2 * second
      # =========================
      #   6B + 3A - 15 = 0
      #  -6B - 2C + 12 = 0
      # =========================
      #   3A - 2C -  3 = 0
      assert Day07.eliminate(
               %{"B" => 2, "A" => 1, constant: -5},
               %{"B" => 3, "C" => 1, constant: -6},
               "B"
             ) == %{"A" => 3, "C" => -2, constant: -3}
    end

    test "drops any other name that cancels along the way" do
      # the subtraction to eliminate B also eliminates A
      #  B + A + C = 3
      #  B + A     = 1
      # ====================
      #  B + A + C - 3 = 0
      #  B + A     - 1 = 0
      # ====================
      #  B + A + C - 3 = 0
      # -B - A     + 1 = 0
      # ====================
      #          C - 2 = 0
      assert Day07.eliminate(
               %{"B" => 1, "A" => 1, "C" => 1, constant: -3},
               %{"B" => 1, "A" => 1, constant: -1},
               "B"
             ) == %{"C" => 1, constant: -2}
    end
  end

  # Examples from https://adventofcode.com/2026/day/7
  describe "example 1" do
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

    test "part 1" do
      assert Day07.part1(@input) == "10185,13797"
    end

    test "part 2" do
      # X is not found in the example input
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
      assert Day07.part2(Aoc.Input.read!(2026, 7)) == "17483,13992"
    end
  end
end
