defmodule Aoc.Y2024.Day05Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day05

  # The example from https://adventofcode.com/2024/day/5 (`mix aoc.example` fills these in)
  @example ~S"""
  47|53
  97|13
  97|61
  97|47
  75|29
  61|13
  75|53
  29|13
  97|29
  53|29
  61|53
  97|53
  61|29
  47|13
  75|47
  97|75
  47|61
  75|61
  47|29
  75|13
  53|13

  75,47,61,53,29
  97,61,53,29,13
  75,29,13
  75,97,47,61,53
  61,13,29
  97,13,75,29,47
  """

  test "part 1 example" do
    assert Day05.part1(@example) == 143
  end

  test "part 2 example" do
    assert Day05.part2(@example) == 123
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day05.part1(Aoc.Input.read!(2024, 5)) == 5208
    end

    test "part 2" do
      assert Day05.part2(Aoc.Input.read!(2024, 5)) == 6732
    end
  end
end
