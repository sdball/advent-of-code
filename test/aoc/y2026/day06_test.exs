defmodule Aoc.Y2026.Day06Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day06

  doctest Aoc.Y2026.Day06, import: true

  describe "peel/1" do
    @input ~S"""
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    test "peel removes the outer ring" do
      assert @input
             |> Day06.parse()
             |> Day06.peel() == %{6 => []}
    end

    test "peel peels a single light" do
      assert Day06.peel(%{6 => []}) == %{}
    end

    test "peeling an empty grid is allowed" do
      assert Day06.peel(%{}) == %{}
    end
  end

  describe "coordinates" do
    @input ~S"""
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    test "calculating distance from a given light" do
      distances = %{
        4 => 0,
        9 => 1,
        1 => 1,
        3 => 2,
        6 => 2,
        2 => 2,
        8 => 3,
        5 => 3,
        7 => 4
      }

      assert @input
             |> Day06.parse()
             |> Day06.distances(4) == distances
    end

    test "finding corners" do
      assert @input
             |> Day06.parse()
             |> Day06.corners() == [2, 3, 4, 7]
    end

    test "finding two corners on the same side" do
      grid = Day06.parse(@input)
      corners = Day06.corners(grid)
      {a, b} = Day06.find_same_side_corners(grid)

      assert a in corners
      assert b in corners
      assert a != b

      # Same side: one edge length apart (2 in the 3×3 example),
      # not diagonally opposite (which would be 4).
      assert Day06.distances(grid, a)[b] == 2
    end

    test "assigning coordinates to the grid from known corners" do
      coordinates = %{
        4 => {0, 0},
        9 => {0, 1},
        2 => {0, 2},
        1 => {1, 0},
        6 => {1, 1},
        5 => {1, 2},
        3 => {2, 0},
        8 => {2, 1},
        7 => {2, 2}
      }

      assert @input
             |> Day06.parse()
             |> Day06.assign_coordinates(4, 2) == coordinates
    end
  end

  describe "transforms" do
    test "generates eight transforms" do
      assert Day06.transforms() |> Enum.map(& &1.({1, 2})) |> Enum.uniq() |> length() == 8
    end

    test "applying transforms" do
      position = {3, 5}

      assert Day06.transforms()
             |> Enum.map(fn transform ->
               transform.(position)
             end)
             |> Enum.sort() == [
               {-5, -3},
               {-5, 3},
               {-3, -5},
               {-3, 5},
               {3, -5},
               {3, 5},
               {5, -3},
               {5, 3}
             ]
    end
  end

  # Examples from https://adventofcode.com/2026/day/6 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    test "part 1" do
      assert Day06.part1(@input) == 6
    end

    test "part 2" do
      anchors = %{
        1 => {11, 20},
        2 => {10, 22},
        3 => {12, 20}
      }

      target = 7

      assert Day06.part2(@input, anchors, target) == "12,22"
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day06.part1(Aoc.Input.read!(2026, 6)) == 596
    end

    test "part 2" do
      anchors = %{
        1 => {47, 30},
        2 => {29, 59},
        3 => {56, 35}
      }

      target = 2026

      assert Day06.part2(Aoc.Input.read!(2026, 6), anchors, target) == "46,58"
    end
  end
end
