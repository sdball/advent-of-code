defmodule Aoc.Y2026.Day02 do
  @moduledoc """
  https://adventofcode.com/2026/day/2
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> travel()

  def part2(input) do
    input
    |> parse()
    |> optimize_for_distance()
    |> travel()
  end

  defp travel(instructions) do
    instructions
    |> Enum.reduce({0, 0}, fn to, {from, total} ->
      {to, total + distance(from, to)}
    end)
    |> elem(1)
  end

  defp parse(input) do
    input
    |> chars()
    |> Enum.map(fn
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
    end)
  end

  # -1 ... +1 so traveling to the same color is 6 not 0
  defp distance(from, to), do: Integer.mod(to - from - 1, 6) + 1

  defp optimize_for_distance(instructions) do
    Enum.sort_by(instructions, fn to -> Integer.mod(-to, 6) end)
  end
end
