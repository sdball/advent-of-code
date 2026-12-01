defmodule Aoc.Y2026.Day01 do
  @moduledoc """
  https://adventofcode.com/2026/day/1
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end)
    |> Enum.take(-3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end

  def parse(input) do
    input
    |> lines()
    |> Enum.map(&String.to_integer/1)
  end
end
