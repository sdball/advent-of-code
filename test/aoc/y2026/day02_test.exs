defmodule Aoc.Y2026.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2026.Day02

  # The examples from https://adventofcode.com/2026/day/2
  # Part 1
  @example1 ~S"obbvb"
  @example2 ~S"roygbv"
  @example3 ~S"vbgyor"
  @example4 ~S"vvvvvv"

  # Part 2
  @example5 ~S"rybryb"
  @example6 ~S"vrvbvg"
  @example7 ~S"groovyyoyo"
  @example8 ~S"roygbvroygbvroygbv"

  test "part 1 example 1" do
    assert Day02.part1(@example1) == 16
  end

  test "part 1 example 2" do
    assert Day02.part1(@example2) == 11
  end

  test "part 1 example 3" do
    assert Day02.part1(@example3) == 30
  end

  test "part 1 example 4" do
    assert Day02.part1(@example4) == 35
  end

  test "part 2 example 1" do
    assert Day02.part2(@example5) == 32
  end

  test "part 2 example 2" do
    assert Day02.part2(@example6) == 33
  end

  test "part 2 example 3" do
    assert Day02.part2(@example7) == 55
  end

  test "part 2 example 4" do
    assert Day02.part2(@example8) == 103
  end

  # Accepted answers recorded to check refactoring attempts
  # `mix aoc.new` records each one after you earn its star.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day02.part1(Aoc.Input.read!(2026, 2)) == 3400
    end

    test "part 2" do
      assert Day02.part2(Aoc.Input.read!(2026, 2)) == 5599
    end
  end
end
