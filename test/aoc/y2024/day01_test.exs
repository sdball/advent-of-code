defmodule Aoc.Y2024.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day01

  # The example from https://adventofcode.com/2024/day/1 (`mix aoc.example` fills these in)
  @example ~S"""
  3   4
  4   3
  2   5
  1   3
  3   9
  3   3
  """

  test "part 1 example" do
    assert Day01.part1(@example) == 11
  end

  test "part 2 example" do
    assert Day01.part2(@example) == 31
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2024, 1)) == 1_660_292
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2024, 1)) == 22_776_016
    end
  end
end
