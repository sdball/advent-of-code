defmodule Aoc.Y2021.Day15Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day15

  # The example from https://adventofcode.com/2021/day/15 (`mix aoc.example` fills these in)
  @example ~S"""
  1163751742
  1381373672
  2136511328
  3694931569
  7463417111
  1319128137
  1359912421
  3125421639
  1293138521
  2311944581
  """

  test "part 1 example" do
    assert Day15.part1(@example) == 40
  end

  test "part 2 example" do
    assert Day15.part2(@example) == 315
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day15.part1(Aoc.Input.read!(2021, 15)) == 508
    end

    test "part 2" do
      assert Day15.part2(Aoc.Input.read!(2021, 15)) == 2872
    end
  end
end
