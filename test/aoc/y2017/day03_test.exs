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

  describe "puzzle input" do
    @describetag :input

    test "part 1", do: assert(Day03.part1(Aoc.Input.read!(2017, 3)) == 480)
  end
end
