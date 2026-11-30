defmodule Aoc.Y2015.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2015.Day01

  # The examples from https://adventofcode.com/2015/day/1
  describe "part 1 examples" do
    test "floor 0", do: for(i <- ["(())", "()()"], do: assert(Day01.part1(i) == 0))
    test "floor 3", do: for(i <- ["(((", "(()(()(", "))((((("], do: assert(Day01.part1(i) == 3))
    test "floor -1", do: for(i <- ["())", "))("], do: assert(Day01.part1(i) == -1))
    test "floor -3", do: for(i <- [")))", ")())())"], do: assert(Day01.part1(i) == -3))
  end

  describe "part 2 examples" do
    test ")", do: assert(Day01.part2(")") == 1)
    test "()())", do: assert(Day01.part2("()())") == 5)
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day01.part1(Aoc.Input.read!(2015, 1)) == 138
    end

    test "part 2" do
      assert Day01.part2(Aoc.Input.read!(2015, 1)) == 1771
    end
  end
end
