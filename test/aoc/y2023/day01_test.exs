defmodule Aoc.Y2023.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2023.Day01

  # The example from https://adventofcode.com/2023/day/1 (`mix aoc.example` fills these in)
  @example ~S"""
  1abc2
  pqr3stu8vwx
  a1b2c3d4e5f
  treb7uchet
  """

  @example_part2 ~S"""
  two1nine
  eightwothree
  abcone2threexyz
  xtwone3four
  4nineeightseven2
  zoneight234
  7pqrstsixteen
  """

  test "part 1 example" do
    assert Day01.part1(@example) == 142
  end

  test "part 2 example" do
    assert Day01.part2(@example_part2) == 281
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2023, 1)) == 54953
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2023, 1)) == 53868
    end
  end
end
