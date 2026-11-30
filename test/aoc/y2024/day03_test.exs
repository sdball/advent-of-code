defmodule Aoc.Y2024.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2024.Day03

  # The example from https://adventofcode.com/2024/day/3 (`mix aoc.example` fills these in)
  @example ~S"""
  xmul(2,4)%&mul[3,7]!@^do_not_mul(5,5)+mul(32,64]then(mul(11,8)mul(8,5))
  """

  @example_part2 ~S"""
  xmul(2,4)&mul[3,7]!^don't()_mul(5,5)+mul(32,64](mul(11,8)undo()?mul(8,5))
  """

  test "part 1 example" do
    assert Day03.part1(@example) == 161
  end

  test "part 2 example" do
    assert Day03.part2(@example_part2) == 48
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day03.part1(Aoc.Input.read!(2024, 3)) == 153_469_856
    end

    test "part 2" do
      assert Day03.part2(Aoc.Input.read!(2024, 3)) == 77_055_967
    end
  end
end
