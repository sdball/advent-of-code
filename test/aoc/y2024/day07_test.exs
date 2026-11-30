defmodule Aoc.Y2024.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day07

  # The example from https://adventofcode.com/2024/day/7 (`mix aoc.example` fills these in)
  @example ~S"""
  190: 10 19
  3267: 81 40 27
  83: 17 5
  156: 15 6
  7290: 6 8 6 15
  161011: 16 10 13
  192: 17 8 14
  21037: 9 7 18 13
  292: 11 6 16 20
  """

  test "part 1 example" do
    assert Day07.part1(@example) == 3749
  end

  test "part 2 example" do
    assert Day07.part2(@example) == 11387
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day07.part1(Aoc.Input.read!(2024, 7)) == 5_837_374_519_342
    end

    test "part 2" do
      assert Day07.part2(Aoc.Input.read!(2024, 7)) == 492_383_931_650_959
    end
  end
end
