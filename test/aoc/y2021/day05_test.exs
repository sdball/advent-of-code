defmodule Aoc.Y2021.Day05Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day05

  # The example from https://adventofcode.com/2021/day/5 (`mix aoc.example` fills these in)
  @example ~S"""
  0,9 -> 5,9
  8,0 -> 0,8
  9,4 -> 3,4
  2,2 -> 2,1
  7,0 -> 7,4
  6,4 -> 2,0
  0,9 -> 2,9
  3,4 -> 1,4
  0,0 -> 8,8
  5,5 -> 8,2
  """

  test "part 1 example" do
    assert Day05.part1(@example) == 5
  end

  test "part 2 example" do
    assert Day05.part2(@example) == 12
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day05.part1(Aoc.Input.read!(2021, 5)) == 4421
    end

    test "part 2" do
      assert Day05.part2(Aoc.Input.read!(2021, 5)) == 18674
    end
  end
end
