defmodule Aoc.Y2024.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day02

  # The example from https://adventofcode.com/2024/day/2 (`mix aoc.example` fills these in)
  @example ~S"""
  7 6 4 2 1
  1 2 7 8 9
  9 7 6 2 1
  1 3 2 4 5
  8 6 4 4 1
  1 3 6 7 9
  """

  test "part 1 example" do
    assert Day02.part1(@example) == 2
  end

  test "part 2 example" do
    assert Day02.part2(@example) == 4
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2024, 2)) == 246
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2024, 2)) == 318
    end
  end
end
