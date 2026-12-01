defmodule Aoc.Y2024.Day02 do
  @moduledoc """
  https://adventofcode.com/2024/day/2

  Red-nosed reports. A report is safe when its levels all increase or all
  decrease, by 1 to 3 at each step. In part 2 the Problem Dampener lets a
  report be safe if removing any single level makes it safe.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> Enum.count(&safe?/1)

  def part2(input), do: input |> parse() |> Enum.count(&dampened_safe?/1)

  def safe?(levels) do
    changes =
      levels
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.map(fn [left, right] -> right - left end)

    Enum.all?(changes, &(&1 in 1..3)) or Enum.all?(changes, &(&1 in -3..-1//1))
  end

  def dampened_safe?(levels) do
    safe?(levels) or
      Enum.any?(0..(length(levels) - 1), &safe?(List.delete_at(levels, &1)))
  end

  defp parse(input), do: integer_lines(input)
end
