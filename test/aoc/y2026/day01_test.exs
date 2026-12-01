defmodule Aoc.Y2026.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day01

  # The example from https://adventofcode.com/2026/day/1 (`mix aoc.new` fills these in)
  @example ~S"""
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "part 1 example" do
    assert Day01.part1(@example) == 186_276
  end

  test "part 2 example" do
    assert Day01.part2(@example) == 193_050
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2026, 1)) == 11_420_235
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2026, 1)) == 54_025_476
    end
  end
end
