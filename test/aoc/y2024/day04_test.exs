defmodule Aoc.Y2024.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day04

  # The example from https://adventofcode.com/2024/day/4 (`mix aoc.example` fills these in)
  @example ~S"""
  MMMSXXMASM
  MSAMXMSMSA
  AMXSXMAAMM
  MSAMASMSMX
  XMASAMXAMM
  XXAMMXXAMA
  SMSMSASXSS
  SAXAMASAAA
  MAMMMXMMMM
  MXMXAXMASX
  """

  test "part 1 example" do
    assert Day04.part1(@example) == 18
  end

  test "part 2 example" do
    assert Day04.part2(@example) == 9
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day04.part1(Aoc.Input.read!(2024, 4)) == 2567
    end

    test "part 2" do
      assert Day04.part2(Aoc.Input.read!(2024, 4)) == 2029
    end
  end
end
