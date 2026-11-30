defmodule Aoc.Y2023.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2023.Day02

  # The example from https://adventofcode.com/2023/day/2 (`mix aoc.example` fills these in)
  @example ~S"""
  Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
  Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
  Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
  Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
  Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
  """

  test "part 1 example" do
    assert Day02.part1(@example) == 8
  end

  test "part 2 example" do
    assert Day02.part2(@example) == 2286
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2023, 2)) == 2685
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2023, 2)) == 83707
    end
  end
end
