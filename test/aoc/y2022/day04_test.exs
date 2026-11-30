defmodule Aoc.Y2022.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day04

  # The example from https://adventofcode.com/2022/day/4 (`mix aoc.example` fills these in)
  @example ~S"""
  2-4,6-8
  2-3,4-5
  5-7,7-9
  2-8,3-7
  6-6,4-6
  2-6,4-8
  """

  test "part 1 example" do
    assert Day04.part1(@example) == 2
  end

  test "part 2 example" do
    assert Day04.part2(@example) == 4
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day04.part1(Aoc.Input.read!(2022, 4)) == 498
    end

    test "part 2" do
      assert Day04.part2(Aoc.Input.read!(2022, 4)) == 859
    end
  end
end
