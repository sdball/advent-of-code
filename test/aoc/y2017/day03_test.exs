defmodule Aoc.Y2017.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2017.Day03

  test "odd_square_below/1" do
    assert Day03.odd_square_below(25) == 25
    assert Day03.odd_square_below(27) == 25
    assert Day03.odd_square_below(37) == 25
    assert Day03.odd_square_below(49) == 49
  end

  test "odd_square_above/1" do
    assert Day03.odd_square_above(25) == 25
    assert Day03.odd_square_above(27) == 49
    assert Day03.odd_square_above(37) == 49
    assert Day03.odd_square_above(49) == 49
  end

  test "odd_square_steps_to_origin/1" do
    assert Day03.odd_square_steps_to_origin(1) == 0
    assert Day03.odd_square_steps_to_origin(9) == 2
    assert Day03.odd_square_steps_to_origin(25) == 4
    assert Day03.odd_square_steps_to_origin(49) == 6
    assert Day03.odd_square_steps_to_origin(81) == 8
  end

  test "cycle_max/1" do
    assert Day03.cycle_max(4) == 2
    assert Day03.cycle_max(10) == 4
    assert Day03.cycle_max(27) == 6
    assert Day03.cycle_max(45) == 6
    assert Day03.cycle_max(57) == 8
  end

  test "cycle_min/1" do
    assert Day03.cycle_min(4) == 1
    assert Day03.cycle_min(10) == 2
    assert Day03.cycle_min(27) == 3
    assert Day03.cycle_min(45) == 3
    assert Day03.cycle_min(57) == 4
  end

  describe "part 1 examples" do
    # it's at the access port
    test "1", do: assert(Day03.steps(1) == 0)
    # such as: down, left, left
    test "12", do: assert(Day03.steps(12) == 3)
    # up, up
    test "23", do: assert(Day03.steps(23) == 2)
    test "1024", do: assert(Day03.steps(1024) == 31)
  end

  test "odd squares sit at the corner of their own ring" do
    assert Day03.steps(9) == 2
    assert Day03.steps(25) == 4
    assert Day03.steps(49) == 6
  end

  # Each square now holds the sum of every neighbor, diagonals included, that
  # was already filled in when the spiral reached it. Square 1 starts with 1:
  #
  #     147  142  133  122   59
  #     304    5    4    2   57
  #     330   10    1    1   54
  #     351   11   23   25   26
  #     362  747  806--->   ...
  #
  # What is the first value written that is larger than the puzzle input?
  describe "part 2 examples" do
    test "larger than 1", do: assert(Day03.part2("1") == 2)
    # larger than, not equal to
    test "larger than 2", do: assert(Day03.part2("2") == 4)
    test "larger than 5", do: assert(Day03.part2("5") == 10)
    # falls between two written values
    test "larger than 100", do: assert(Day03.part2("100") == 122)
    test "larger than 747", do: assert(Day03.part2("747") == 806)
  end

  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2017, 3)) == 480
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2017, 3)) == 349_975
    end
  end
end
