defmodule Aoc.Y2026.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day04

  # Examples from https://adventofcode.com/2026/day/4 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    test "part 1" do
      assert Day04.part1(@input) == 16
    end
  end

  describe "example 2" do
    @input "rgbrgbrgbr"

    test "part 1" do
      assert Day04.part1(@input) == 3
    end
  end

  describe "example 3" do
    @input "?rv"

    test "part 1" do
      assert Day04.part1(@input) == 2
    end
  end

  describe "example 4" do
    @input "o??v???y"

    test "part 1" do
      assert Day04.part1(@input) == 5
    end
  end

  describe "example 5" do
    @input "??bg?v??"

    test "part 1" do
      assert Day04.part1(@input) == 4
    end
  end

  describe "example 6" do
    @input "??b?????"

    test "part 1" do
      assert Day04.part1(@input) == 1
    end
  end

  describe "example 7" do
    @input "???"

    test "part 1" do
      assert Day04.part1(@input) == 1
    end
  end

  describe "example 8" do
    @input ~S"""
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    test "part 2" do
      assert Day04.part2(@input) == 16
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day04.part1(Aoc.Input.read!(2026, 4)) == 7918
    end

    test "part 2" do
      assert Day04.part2(Aoc.Input.read!(2026, 4)) == 1738
    end
  end
end
