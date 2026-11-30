defmodule Aoc.Y2022.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day03

  # The example from https://adventofcode.com/2022/day/3 (`mix aoc.example` fills these in)
  @example ~S"""
  vJrwpWtwJgWrhcsFMMfFFhFp
  jqHRNqRjqzjGDLGLrsFMfFZSrLrFZsSL
  PmmdzqPrVvPwwTWBwg
  wMqvLMZHhHMvwLHjbvcjnnSBnvTQFn
  ttgJtRGJQctTZtZT
  CrZsJsPPZsGzwwsLwLmpwMDw
  """

  test "part 1 example" do
    assert Day03.part1(@example) == 157
  end

  test "part 2 example" do
    assert Day03.part2(@example) == 70
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2022, 3)) == 8401
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2022, 3)) == 2641
    end
  end
end
