defmodule Aoc.Y2026.Day08Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day08

  # Examples from https://adventofcode.com/2026/day/8 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    Seed: abcde
    Password start: 60
    Password length: 8
    """
    test "part 1" do
      assert Day08.part1(@input) == "dceacbed"
    end

    @tag :skip
    test "part 2" do
      assert Day08.part2(@input) == "PLACEHOLDER"
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day08.part1(Aoc.Input.read!(2026, 8)) == "jbcdhvdfvbcdfnjb"
    end

    @tag :skip
    test "part 2" do
      assert Day08.part2(Aoc.Input.read!(2026, 8)) == "unknown"
    end
  end
end
