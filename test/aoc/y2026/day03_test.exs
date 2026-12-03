defmodule Aoc.Y2026.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day03

  # Examples from https://adventofcode.com/2026/day/3 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    #...#
    .....
    .....
    .....
    #...#
    """

    test "part 1" do
      assert Day03.part1(@input) == 1
    end

    test "part 2" do
      assert Day03.part2(@input) == 1
    end
  end

  describe "example 2" do
    @input ~S"""
    .#..#
    .....
    .....
    .#..#
    .....
    """

    test "part 1" do
      assert Day03.part1(@input) == 1
    end
  end

  describe "example 3" do
    @input ~S"""
    .....
    .....
    .##..
    .##..
    .....
    """

    test "part 1" do
      assert Day03.part1(@input) == 1
    end
  end

  describe "example 4" do
    @input ~S"""
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """

    test "part 1" do
      assert Day03.part1(@input) == 1
    end

    test "part 2" do
      assert Day03.part2(@input) == 5
    end
  end

  describe "example 5" do
    @input ~S"""
    #..#
    .##.
    .##.
    #..#
    """

    test "part 1" do
      assert Day03.part1(@input) == 2
    end
  end

  describe "example 6" do
    @input ~S"""
    #...#
    .....
    ..#.#
    .....
    #.#.#
    """

    test "part 1" do
      assert Day03.part1(@input) == 2
    end
  end

  describe "example 7" do
    @input ~S"""
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    """

    test "part 1" do
      assert Day03.part1(@input) == 2
    end
  end

  describe "example 8" do
    @input ~S"""
    .##..
    .##.#
    .....
    #.##.
    ..##.
    """

    test "part 1" do
      assert Day03.part1(@input) == 2
    end
  end

  describe "example 9" do
    @input ~S"""
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """

    test "part 1" do
      assert Day03.part1(@input) == 5
    end
  end

  describe "example 10" do
    @input ~S"""
    #####
    #####
    #####
    #####
    #####
    """

    test "part 1" do
      assert Day03.part1(@input) == 30
    end
  end

  describe "example 11" do
    @input ~S"""
    .#...
    ....#
    .....
    #....
    ...#.
    """

    test "part 2" do
      assert Day03.part2(@input) == 1
    end
  end

  describe "example 12" do
    @input ~S"""
    ..#..
    .....
    #...#
    .....
    ..#..
    """

    test "part 2" do
      assert Day03.part2(@input) == 1
    end
  end

  describe "example 13" do
    @input ~S"""
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    """

    test "part 2" do
      assert Day03.part2(@input) == 1
    end
  end

  describe "example 14" do
    @input ~S"""
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
    """

    test "part 2" do
      assert Day03.part2(@input) == 6
    end
  end

  describe "example 15" do
    @input ~S"""
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    """

    test "part 2" do
      assert Day03.part2(@input) == 6
    end
  end

  describe "example 16" do
    @input ~S"""
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    """

    test "part 2" do
      assert Day03.part2(@input) == 196
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2026, 3)) == 327
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2026, 3)) == 1242
    end
  end
end
