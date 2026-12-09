defmodule Aoc.Y2026.Day08Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day08

  describe "step_for/2 with a seed length of 5" do
    test "step is in the seed" do
      assert Day08.step_for(1, 5) == 0
    end

    test "step just after the seed" do
      assert Day08.step_for(6, 5) == 1
    end

    test "step two" do
      assert Day08.step_for(7, 5) == 2
      assert Day08.step_for(8, 5) == 2
    end

    test "step three" do
      assert Day08.step_for(9, 5) == 3
      assert Day08.step_for(10, 5) == 3
      assert Day08.step_for(11, 5) == 3
    end

    test "position 30" do
      assert Day08.step_for(30, 5) == 7
    end

    test "position one hundred thousand can calculate" do
      assert Day08.step_for(1000_000, 5)
    end

    test "position one hundred million can calculate" do
      assert Day08.step_for(100_000_000, 5)
    end

    test "position one hundred billion can calculate" do
      assert Day08.step_for(100_000_000_000, 5)
    end

    test "position one hundred trillion can calculate" do
      assert Day08.step_for(100_000_000_000_000, 5)
    end
  end

  describe "generated_length/2 with a seed length of 5" do
    test "step 0" do
      assert Day08.generated_length(0, 5) == 5
    end

    test "step 1" do
      assert Day08.generated_length(1, 5) == 6
    end

    test "step 2" do
      assert Day08.generated_length(2, 5) == 8
    end

    test "step 3" do
      assert Day08.generated_length(3, 5) == 11
    end
  end

  describe "source/2 with a seed length of 5" do
    test "source is in the seed" do
      assert Day08.source(1, 5) == 1
      assert Day08.source(2, 5) == 2
      assert Day08.source(3, 5) == 3
      assert Day08.source(4, 5) == 4
      assert Day08.source(5, 5) == 5
    end

    test "source for step 2" do
      assert Day08.source(6, 5) == 1
    end

    test "sources for step 2" do
      assert Day08.source(7, 5) == 3
      assert Day08.source(8, 5) == 2
    end
  end

  describe "calculate/3 with seed abcde" do
    test "match the seed" do
      assert Day08.calculate("abcde", 1, 5) == "abcde"
    end

    test "one character from step 6" do
      assert Day08.calculate("abcde", 6, 1) == "a"
    end

    test "three characters from step 6" do
      assert Day08.calculate("abcde", 6, 3) == "acb"
    end
  end

  # Examples from https://adventofcode.com/2026/day/8 (`mix aoc.new` fills these in)
  # One describe per example: @input is redefined in each, and the tests
  # below it read that example's input.
  describe "example 1" do
    @input ~S"""
    Seed: abcde
    Password start: 60
    Password length: 8
    """
    test "part 1" do
      assert Day08.part1(@input) == "dceacbed"
    end

    test "part 2" do
      assert Day08.part2(@input) == "edebcaac"
    end
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day08.part1(Aoc.Input.read!(2026, 8)) == "jbcdhvdfvbcdfnjb"
    end

    test "part 2" do
      assert Day08.part2(Aoc.Input.read!(2026, 8)) == "fdhvnjbbvfnjbcdh"
    end
  end
end
