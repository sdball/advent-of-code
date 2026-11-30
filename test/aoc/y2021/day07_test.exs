defmodule Aoc.Y2021.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day07

  # The example from https://adventofcode.com/2021/day/7 (`mix aoc.example` fills these in)
  @example ~S"""
  16,1,2,0,4,2,7,1,2,14
  """

  test "part 1 example" do
    assert Day07.part1(@example) == 37
  end

  test "part 2 example" do
    assert Day07.part2(@example) == 168
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day07.part1(Aoc.Input.read!(2021, 7)) == 335_330
    end

    test "part 2" do
      assert Day07.part2(Aoc.Input.read!(2021, 7)) == 92_439_766
    end
  end
end
