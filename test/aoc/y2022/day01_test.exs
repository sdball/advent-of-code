defmodule Aoc.Y2022.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day01

  # The example from https://adventofcode.com/2022/day/1 (`mix aoc.example` fills these in)
  @example ~S"""
  1000
  2000
  3000

  4000

  5000
  6000

  7000
  8000
  9000

  10000
  """

  test "part 1 example" do
    assert Day01.part1(@example) == 24000
  end

  test "part 2 example" do
    assert Day01.part2(@example) == 45000
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2022, 1)) == 70509
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2022, 1)) == 208_567
    end
  end
end
