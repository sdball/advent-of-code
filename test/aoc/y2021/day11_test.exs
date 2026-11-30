defmodule Aoc.Y2021.Day11Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day11

  # The example from https://adventofcode.com/2021/day/11 (`mix aoc.example` fills these in)
  @example ~S"""
  5483143223
  2745854711
  5264556173
  6141336146
  6357385478
  4167524645
  2176841721
  6882881134
  4846848554
  5283751526
  """

  test "part 1 example" do
    assert Day11.part1(@example) == 1656
  end

  test "part 2 example" do
    assert Day11.part2(@example) == 195
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day11.part1(Aoc.Input.read!(2021, 11)) == 1713
    end

    test "part 2" do
      assert Day11.part2(Aoc.Input.read!(2021, 11)) == 502
    end
  end
end
