defmodule Aoc.Y2022.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day07

  # The example from https://adventofcode.com/2022/day/7 (`mix aoc.example` fills these in)
  @example ~S"""
  $ cd /
  $ ls
  dir a
  14848514 b.txt
  8504156 c.dat
  dir d
  $ cd a
  $ ls
  dir e
  29116 f
  2557 g
  62596 h.lst
  $ cd e
  $ ls
  584 i
  $ cd ..
  $ cd ..
  $ cd d
  $ ls
  4060174 j
  8033020 d.log
  5626152 d.ext
  7214296 k
  """

  test "part 1 example" do
    assert Day07.part1(@example) == 95437
  end

  test "part 2 example" do
    assert Day07.part2(@example) == 24_933_642
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day07.part1(Aoc.Input.read!(2022, 7)) == 1_491_614
    end

    test "part 2" do
      assert Day07.part2(Aoc.Input.read!(2022, 7)) == 6_400_111
    end
  end
end
