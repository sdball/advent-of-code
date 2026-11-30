defmodule Aoc.Y2024.Day08Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day08

  # Paste the example from https://adventofcode.com/2024/day/8
  @example ~S"""
  ............
  ........0...
  .....0......
  .......0....
  ....0.......
  ......A.....
  ............
  ............
  ........A...
  .........A..
  ............
  ............
  """

  test "part 1 example" do
    assert Day08.part1(@example) == 14
  end

  test "part 2 example" do
    assert Day08.part2(@example) == 34
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day08.part1(Aoc.Input.read!(2024, 8)) == 364
    end

    test "part 2" do
      assert Day08.part2(Aoc.Input.read!(2024, 8)) == 1231
    end
  end
end
