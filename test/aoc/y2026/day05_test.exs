defmodule Aoc.Y2026.Day05Test do
  use ExUnit.Case, async: true

  doctest Aoc.Y2026.Day05, import: true

  alias Aoc.Y2026.Day05

  # Examples from https://adventofcode.com/2026/day/5 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    test "part 1" do
      assert Day05.part1(@input) == 4268
    end

    test "part 2" do
      assert Day05.part2(@input) == 35_332_647
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day05.part1(Aoc.Input.read!(2026, 5)) == 20946
    end

    test "part 2" do
      assert Day05.part2(Aoc.Input.read!(2026, 5)) == 38_466_243
    end
  end
end
