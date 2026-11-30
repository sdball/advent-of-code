defmodule Aoc.Y2017.Day02 do
  @moduledoc """
  https://adventofcode.com/2017/day/2

  Corruption checksum over a spreadsheet of integer rows.
  """

  import Aoc.Parse

  @doc "Sum of (max - min) for each row."
  def part1(input), do: input |> integer_lines() |> checksum()

  @doc "Sum of the quotient of the one evenly divisible pair in each row."
  def part2(input) do
    input
    |> integer_lines()
    |> Enum.map(&evenly_divisible_values/1)
    |> divide_pairs()
    |> Enum.sum()
  end

  def checksum(rows), do: rows |> Enum.map(&(Enum.max(&1) - Enum.min(&1))) |> Enum.sum()

  def divide_pairs(pairs), do: Enum.map(pairs, fn [a, b] -> div(max(a, b), min(a, b)) end)

  @doc "The pair `[larger, smaller]` in a row where one evenly divides the other."
  def evenly_divisible_values(row) do
    indexed = Enum.with_index(row)

    Enum.find_value(indexed, fn {a, i} ->
      Enum.find_value(indexed, fn {b, j} ->
        if i != j and rem(a, b) == 0, do: Enum.sort([a, b], :desc)
      end)
    end)
  end
end
