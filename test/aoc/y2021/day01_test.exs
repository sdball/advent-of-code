defmodule Aoc.Y2021.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day01

  # The example from https://adventofcode.com/2021/day/1 (`mix aoc.example` fills these in)
  @example ~S"""
  199
  200
  208
  210
  200
  207
  240
  269
  260
  263
  """

  test "part 1 example" do
    assert Day01.part1(@example) == 7
  end

  test "part 2 example" do
    assert Day01.part2(@example) == 5
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2021, 1)) == 1477
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2021, 1)) == 1523
    end
  end
end
