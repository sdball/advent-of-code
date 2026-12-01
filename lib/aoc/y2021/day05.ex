defmodule Aoc.Y2021.Day05 do
  @moduledoc """
  https://adventofcode.com/2021/day/5

  Hydrothermal vents: count points where at least two vent lines overlap.
  Part 1 only considers horizontal and vertical lines; part 2 adds 45°
  diagonals.
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.filter(fn {{x1, y1}, {x2, y2}} -> x1 == x2 or y1 == y2 end)
    |> count_overlaps()
  end

  def part2(input) do
    input
    |> parse()
    |> count_overlaps()
  end

  def count_overlaps(vents) do
    vents
    |> Enum.flat_map(&points/1)
    |> Enum.frequencies()
    |> Enum.count(fn {_point, count} -> count >= 2 end)
  end

  def points({{x1, y1}, {x2, y2}}) when x1 == x2 or y1 == y2 do
    for x <- span(x1, x2), y <- span(y1, y2), do: {x, y}
  end

  def points({{x1, y1}, {x2, y2}}), do: Enum.zip(span(x1, x2), span(y1, y2))

  defp span(from, to) when from <= to, do: from..to//1
  defp span(from, to), do: from..to//-1

  defp parse(input) do
    input
    |> integer_lines()
    |> Enum.map(fn [x1, y1, x2, y2] -> {{x1, y1}, {x2, y2}} end)
  end
end
