defmodule Aoc.Y2022.Day05Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day05

  # The example from https://adventofcode.com/2022/day/5 (`mix aoc.example` fills these in)
  @example ~S"""
      [D]    
  [N] [C]    
  [Z] [M] [P]
   1   2   3 

  move 1 from 2 to 1
  move 3 from 1 to 3
  move 2 from 2 to 1
  move 1 from 1 to 2
  """

  test "part 1 example" do
    assert Day05.part1(@example) == "CMZ"
  end

  test "part 2 example" do
    assert Day05.part2(@example) == "MCD"
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day05.part1(Aoc.Input.read!(2022, 5)) == "GRTSWNJHH"
    end

    test "part 2" do
      assert Day05.part2(Aoc.Input.read!(2022, 5)) == "QLFQDBBHM"
    end
  end
end
