defmodule Aoc.Y2022.Day08Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day08

  # The example from https://adventofcode.com/2022/day/8 (`mix aoc.example` fills these in)
  @example ~S"""
  30373
  25512
  65332
  33549
  35390
  """

  test "part 1 example" do
    assert Day08.part1(@example) == 21
  end

  test "part 2 example" do
    assert Day08.part2(@example) == 8
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day08.part1(Aoc.Input.read!(2022, 8)) == 1676
    end

    test "part 2" do
      assert Day08.part2(Aoc.Input.read!(2022, 8)) == 313_200
    end
  end
end
