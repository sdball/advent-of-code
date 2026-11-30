defmodule Aoc.Y2021.Day09Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day09

  # The example from https://adventofcode.com/2021/day/9 (`mix aoc.example` fills these in)
  @example ~S"""
  2199943210
  3987894921
  9856789892
  8767896789
  9899965678
  """

  test "part 1 example" do
    assert Day09.part1(@example) == 15
  end

  test "part 2 example" do
    assert Day09.part2(@example) == 1134
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day09.part1(Aoc.Input.read!(2021, 9)) == 478
    end

    test "part 2" do
      assert Day09.part2(Aoc.Input.read!(2021, 9)) == 1_327_014
    end
  end
end
