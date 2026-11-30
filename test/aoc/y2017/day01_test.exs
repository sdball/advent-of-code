defmodule Aoc.Y2017.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2017.Day01

  describe "part 1 examples" do
    # because the first digit (1) matches the second digit
    # and the third digit (2) matches the fourth digit
    test "1122", do: assert(Day01.part1("1122") == 3)
    # because each digit (all 1) matches the next
    test "1111", do: assert(Day01.part1("1111") == 4)
    # because no digit matches the next
    test "1234", do: assert(Day01.part1("1234") == 0)
    # because the only digit that matches the next one is the last digit, 9
    test "91212129", do: assert(Day01.part1("91212129") == 9)
  end

  describe "part 2 examples" do
    # the list contains 4 items, and all four digits match the digit 2 items ahead
    test "1212", do: assert(Day01.part2("1212") == 6)
    # every comparison is between a 1 and a 2
    test "1221", do: assert(Day01.part2("1221") == 0)
    # both 2s match each other, but no other digit has a match
    test "123425", do: assert(Day01.part2("123425") == 4)
    test "123123", do: assert(Day01.part2("123123") == 12)
    test "12131415", do: assert(Day01.part2("12131415") == 4)
  end

  describe "puzzle input" do
    @describetag :input

    test "part 1", do: assert(Day01.part1(Aoc.Input.read!(2017, 1)) == 1044)
    test "part 2", do: assert(Day01.part2(Aoc.Input.read!(2017, 1)) == 1054)
  end
end
