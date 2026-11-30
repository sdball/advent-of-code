defmodule Aoc.Y2021.Day10Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day10

  # The example from https://adventofcode.com/2021/day/10 (`mix aoc.example` fills these in)
  @example ~S"""
  [({(<(())[]>[[{[]{<()<>>
  [(()[<>])]({[<{<<[]>>(
  {([(<{}[<>[]}>{[]{[(<()>
  (((({<>}<{<{<>}{[]{[]{}
  [[<[([]))<([[{}[[()]]]
  [{[{({}]{}}([{[{{{}}([]
  {<[[]]>}<{[{[{[]{()[[[]
  [<(<(<(<{}))><([]([]()
  <{([([[(<>()){}]>(<<{{
  <{([{{}}[<[[[<>{}]]]>[]]
  """

  test "part 1 example" do
    assert Day10.part1(@example) == 26397
  end

  test "part 2 example" do
    assert Day10.part2(@example) == 288_957
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day10.part1(Aoc.Input.read!(2021, 10)) == 339_477
    end

    test "part 2" do
      assert Day10.part2(Aoc.Input.read!(2021, 10)) == 3_049_320_156
    end
  end
end
