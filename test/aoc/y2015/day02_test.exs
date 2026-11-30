defmodule Aoc.Y2015.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2015.Day02

  # The examples from https://adventofcode.com/2015/day/2
  test "part 1 examples" do
    assert Day02.part1("2x3x4") == 58
    assert Day02.part1("1x1x10") == 43
    assert Day02.part1("2x3x4\n1x1x10\n") == 58 + 43
  end

  test "part 2 examples" do
    assert Day02.part2("2x3x4") == 34
    assert Day02.part2("1x1x10") == 14
    assert Day02.part2("2x3x4\n1x1x10\n") == 34 + 14
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2015, 2)) == 1_598_415
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2015, 2)) == 3_812_909
    end
  end
end
