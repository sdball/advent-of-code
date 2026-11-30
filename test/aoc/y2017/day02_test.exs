defmodule Aoc.Y2017.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2017.Day02

  # For each row, determine the difference between the largest value and the
  # smallest value; the checksum is the sum of all of these differences.
  test "part 1 example" do
    assert Day02.checksum([[5, 1, 9, 5], [7, 5, 3], [2, 4, 6, 8]]) == 18
    assert Day02.part1("5 1 9 5\n7 5 3\n2 4 6 8") == 18
    assert Day02.part1("5 1 9 5") == 8
  end

  test "divide_pairs/1" do
    assert Day02.divide_pairs([[10, 5], [70, 10]]) == [2, 7]
  end

  test "evenly_divisible_values/1" do
    assert Day02.evenly_divisible_values([2, 3, 4]) == [4, 2]
    assert Day02.evenly_divisible_values([3, 13, 7, 70]) == [70, 7]
  end

  # find the only two numbers in each row where one evenly divides the other,
  # divide them, and add up each line's result
  test "part 2 example" do
    example = "5 9 2 8\n9 4 7 3\n3 8 6 5"

    assert example |> Aoc.Parse.integer_lines() |> Enum.map(&Day02.evenly_divisible_values/1) ==
             [[8, 2], [9, 3], [6, 3]]

    assert Day02.part2(example) == 9
  end

  describe "puzzle input" do
    @describetag :input

    test "part 1", do: assert(Day02.part1(Aoc.Input.read!(2017, 2)) == 51139)
    test "part 2", do: assert(Day02.part2(Aoc.Input.read!(2017, 2)) == 272)
  end
end
