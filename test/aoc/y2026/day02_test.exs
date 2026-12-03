defmodule Aoc.Y2026.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day02

  # The examples from https://adventofcode.com/2026/day/2
  # Each example's input is also its test's name.
  describe "part 1 examples" do
    for {input, expected} <- [
          {"obbvb", 16},
          {"roygbv", 11},
          {"vbgyor", 30},
          {"vvvvvv", 35}
        ] do
      test input do
        assert Day02.part1(unquote(input)) == unquote(expected)
      end
    end
  end

  describe "part 2 examples" do
    for {input, expected} <- [
          {"rybryb", 32},
          {"vrvbvg", 33},
          {"groovyyoyo", 55},
          {"roygbvroygbvroygbv", 103}
        ] do
      test input do
        assert Day02.part2(unquote(input)) == unquote(expected)
      end
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2026, 2)) == 3400
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2026, 2)) == 5599
    end
  end
end
