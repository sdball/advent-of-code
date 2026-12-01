defmodule Aoc.Y2026.Day01 do
  @moduledoc """
  https://adventofcode.com/2026/day/1
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> ids_least_to_most_common()
    # last three
    |> Enum.take(-3)
    |> Enum.product()
  end

  def part2(input) do
    input
    |> ids_least_to_most_common()
    # first three
    |> Enum.take(3)
    |> Enum.product()
  end

  defp parse(input) do
    input
    |> lines()
    |> Enum.map(&String.to_integer/1)
  end

  defp ids_least_to_most_common(input) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end)
    |> Enum.map(fn {id, _count} -> id end)
  end
end
