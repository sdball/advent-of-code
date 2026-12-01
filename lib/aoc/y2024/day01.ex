defmodule Aoc.Y2024.Day01 do
  @moduledoc """
  https://adventofcode.com/2024/day/1

  Historian hysteria: two lists of location ids, side by side. Part 1 pairs
  them up smallest to smallest and sums the distances; part 2 scores each
  left id by how often it appears in the right list.
  """

  import Aoc.Parse

  def part1(input) do
    {left, right} = parse(input)

    Enum.zip(Enum.sort(left), Enum.sort(right))
    |> Enum.map(fn {l, r} -> abs(l - r) end)
    |> Enum.sum()
  end

  def part2(input) do
    {left, right} = parse(input)
    counts = Enum.frequencies(right)

    left
    |> Enum.map(&(&1 * Map.get(counts, &1, 0)))
    |> Enum.sum()
  end

  defp parse(input) do
    input
    |> integer_lines()
    |> Enum.map(&List.to_tuple/1)
    |> Enum.unzip()
  end
end
