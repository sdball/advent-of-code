defmodule Aoc.Y2021.Day14Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day14

  # The example from https://adventofcode.com/2021/day/14 (`mix aoc.example` fills these in)
  @example ~S"""
  NNCB

  CH -> B
  HH -> N
  CB -> H
  NH -> C
  HB -> C
  HC -> B
  HN -> C
  NN -> C
  BH -> H
  NC -> B
  NB -> B
  BN -> B
  BB -> N
  BC -> B
  CC -> N
  CN -> C
  """

  test "part 1 example" do
    assert Day14.part1(@example) == 1588
  end

  test "part 2 example" do
    assert Day14.part2(@example) == 2_188_189_693_529
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day14.part1(Aoc.Input.read!(2021, 14)) == 3284
    end

    test "part 2" do
      assert Day14.part2(Aoc.Input.read!(2021, 14)) == 4_302_675_529_689
    end
  end
end
