defmodule Aoc.Y2021.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day02

  # The example from https://adventofcode.com/2021/day/2 (`mix aoc.example` fills these in)
  @example ~S"""
  forward 5
  down 5
  forward 8
  up 3
  down 8
  forward 2
  """

  test "part 1 example" do
    assert Day02.part1(@example) == 150
  end

  test "part 2 example" do
    assert Day02.part2(@example) == 900
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2021, 2)) == 1_459_206
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2021, 2)) == 1_320_534_480
    end
  end
end
