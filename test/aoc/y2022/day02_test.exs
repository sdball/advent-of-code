defmodule Aoc.Y2022.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day02

  # The example from https://adventofcode.com/2022/day/2 (`mix aoc.example` fills these in)
  @example ~S"""
  A Y
  B X
  C Z
  """

  test "part 1 example" do
    assert Day02.part1(@example) == 15
  end

  test "part 2 example" do
    assert Day02.part2(@example) == 12
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2022, 2)) == 13005
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2022, 2)) == 11373
    end
  end
end
