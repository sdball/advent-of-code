defmodule Aoc.Y2015.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2015.Day03

  # The examples from https://adventofcode.com/2015/day/3
  test "part 1 examples" do
    assert Day03.part1(">") == 2
    assert Day03.part1("^>v<") == 4
    assert Day03.part1("^v^v^v^v^v") == 2
  end

  test "part 2 examples" do
    assert Day03.part2("^v") == 3
    assert Day03.part2("^>v<") == 3
    assert Day03.part2("^v^v^v^v^v") == 11
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2015, 3)) == 2081
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2015, 3)) == 2341
    end
  end
end
