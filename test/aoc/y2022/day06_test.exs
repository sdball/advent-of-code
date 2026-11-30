defmodule Aoc.Y2022.Day06Test do
  use ExUnit.Case, async: true

  alias Aoc.Y2022.Day06

  # The examples from https://adventofcode.com/2022/day/6: {buffer, packet marker, message marker}
  @examples [
    {"mjqjpqmgbljsphdztnvjfqwrcgsmlb", 7, 19},
    {"bvwbjplbgvbhsrlpgdmjqwftvncz", 5, 23},
    {"nppdvjthqldpwncqszvftbrmjlhg", 6, 23},
    {"nznrnfrfntjfmvfwmzdfjlvtqnbhcprsg", 10, 29},
    {"zcfzfwzzqfrljwzlrfnpqdbhtmscgvjw", 11, 26}
  ]

  test "part 1 examples" do
    for {buffer, packet, _message} <- @examples, do: assert(Day06.part1(buffer) == packet)
  end

  test "part 2 examples" do
    for {buffer, _packet, message} <- @examples, do: assert(Day06.part2(buffer) == message)
  end

  # Record accepted answers here so refactors can't silently break them.
  # Excluded by default; run with `mix test --include input`.
  describe "puzzle input" do
    @describetag :input

    test "part 1" do
      assert Day06.part1(Aoc.Input.read!(2022, 6)) == 1531
    end

    test "part 2" do
      assert Day06.part2(Aoc.Input.read!(2022, 6)) == 2518
    end
  end
end
