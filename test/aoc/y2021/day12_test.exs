defmodule Aoc.Y2021.Day12Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2021.Day12

  # The example from https://adventofcode.com/2021/day/12 (`mix aoc.example` fills these in)
  @example ~S"""
  start-A
  start-b
  A-c
  A-b
  b-d
  A-end
  b-end
  """

  test "part 1 example" do
    assert Day12.part1(@example) == 10
  end

  test "part 2 example" do
    assert Day12.part2(@example) == 36
  end

  @larger_example ~S"""
  dc-end
  HN-start
  start-kj
  dc-start
  dc-HN
  LN-dc
  HN-end
  kj-sa
  kj-HN
  kj-dc
  """

  @even_larger_example ~S"""
  fs-end
  he-DX
  fs-he
  start-DX
  pj-DX
  end-zg
  zg-sl
  zg-pj
  pj-he
  RW-he
  fs-DX
  pj-RW
  zg-RW
  start-pj
  he-WI
  zg-he
  pj-fs
  start-RW
  """

  test "larger examples" do
    assert Day12.part1(@larger_example) == 19
    assert Day12.part2(@larger_example) == 103
    assert Day12.part1(@even_larger_example) == 226
    assert Day12.part2(@even_larger_example) == 3509
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day12.part1(Aoc.Input.read!(2021, 12)) == 3713
    end

    test "part 2" do
      assert Day12.part2(Aoc.Input.read!(2021, 12)) == 91292
    end
  end
end
