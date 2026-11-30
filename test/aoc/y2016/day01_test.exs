defmodule Aoc.Y2016.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2016.Day01

  describe "follow/1" do
    test "following no input is a distance of 0 blocks from the start" do
      assert Day01.follow("") == 0
    end

    test "following R2, L3 is a distance of 5 blocks from the start" do
      assert Day01.follow("R2, L3") == 5
    end

    test "following R2, R2, R2 is a distance of 2 blocks from the start" do
      assert Day01.follow("R2, R2, R2") == 2
    end

    test "following R5, L5, R5, R3 is a distance of 12 blocks from the start" do
      assert Day01.follow("R5, L5, R5, R3") == 12
    end

    test "following L24, R24 is a distance of 48 blocks from the start" do
      assert Day01.follow("L24, R24") == 48
    end
  end

  describe "list_of/1" do
    test "an empty string is an empty list of instructions" do
      assert Day01.list_of("") == []
    end

    test "a single instruction is broken down into turn and distance" do
      assert Day01.list_of("R5") == [:right, 5]
    end

    test "instructions with large distances are handled correctly" do
      assert Day01.list_of("R192, L48") == [:right, 192, :left, 48]
    end

    test "a series of instructions is broken down into turns and distances" do
      assert Day01.list_of("R2, L3") == [:right, 2, :left, 3]
    end

    test "newlines in the instructions are ignored" do
      assert Day01.list_of("R2,\nL3") == [:right, 2, :left, 3]
    end
  end

  test "part 2 example" do
    assert Day01.part2("R8, R4, R4, R8") == 4
  end

  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2016, 1)) == 239
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2016, 1)) == 141
    end
  end
end
