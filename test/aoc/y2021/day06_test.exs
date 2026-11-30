defmodule Aoc.Y2021.Day06Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day06

  # The example from https://adventofcode.com/2021/day/6 (`mix aoc.example` fills these in)
  @example ~S"""
  3,4,3,1,2
  """

  test "part 1 example" do
    assert Day06.part1(@example) == 5934
  end

  test "part 2 example" do
    assert Day06.part2(@example) == 26_984_457_539
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day06.part1(Aoc.Input.read!(2021, 6)) == 390_011
    end

    test "part 2" do
      assert Day06.part2(Aoc.Input.read!(2021, 6)) == 1_746_710_169_834
    end
  end
end
