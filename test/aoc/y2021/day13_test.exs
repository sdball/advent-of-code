defmodule Aoc.Y2021.Day13Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day13

  # The example from https://adventofcode.com/2021/day/13 (`mix aoc.example` fills these in)
  @example ~S"""
  6,10
  0,14
  9,10
  0,3
  10,4
  4,11
  6,0
  6,12
  4,1
  0,13
  10,12
  3,4
  3,0
  8,4
  1,10
  2,14
  8,10
  9,0

  fold along y=7
  fold along x=5
  """

  test "part 1 example" do
    assert Day13.part1(@example) == 17
  end

  test "part 2 example: the dots make a square" do
    assert Day13.part2(@example) ==
             """
             #####
             #...#
             #...#
             #...#
             #####\
             """
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day13.part1(Aoc.Input.read!(2021, 13)) == 687
    end

    test "part 2" do
      # FGKCKBZG
      assert Day13.part2(Aoc.Input.read!(2021, 13)) ==
               """
               ####..##..#..#..##..#..#.###..####..##.
               #....#..#.#.#..#..#.#.#..#..#....#.#..#
               ###..#....##...#....##...###....#..#...
               #....#.##.#.#..#....#.#..#..#..#...#.##
               #....#..#.#.#..#..#.#.#..#..#.#....#..#
               #.....###.#..#..##..#..#.###..####..###\
               """
    end
  end
end
