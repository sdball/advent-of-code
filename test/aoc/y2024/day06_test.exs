defmodule Aoc.Y2024.Day06Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day06

  # The example from https://adventofcode.com/2024/day/6 (`mix aoc.example` fills these in)
  @example ~S"""
  ....#.....
  .........#
  ..........
  ..#.......
  .......#..
  ..........
  .#..^.....
  ........#.
  #.........
  ......#...
  """

  test "part 1 example" do
    assert Day06.part1(@example) == 41
  end

  test "part 2 example" do
    assert Day06.part2(@example) == 6
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day06.part1(Aoc.Input.read!(2024, 6)) == 5444
    end

    test "part 2" do
      assert Day06.part2(Aoc.Input.read!(2024, 6)) == 1946
    end
  end
end
