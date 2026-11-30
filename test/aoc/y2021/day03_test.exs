defmodule Aoc.Y2021.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day03

  # The example from https://adventofcode.com/2021/day/3 (`mix aoc.example` fills these in)
  @example ~S"""
  00100
  11110
  10110
  10111
  10101
  01111
  00111
  11100
  10000
  11001
  00010
  01010
  """

  test "part 1 example" do
    assert Day03.part1(@example) == 198
  end

  test "part 2 example" do
    assert Day03.part2(@example) == 230
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2021, 3)) == 3_242_606
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2021, 3)) == 4_856_080
    end
  end
end
