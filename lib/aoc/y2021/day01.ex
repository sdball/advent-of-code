defmodule Aoc.Y2021.Day01 do
  @moduledoc """
  https://adventofcode.com/2021/day/1

  Sonar sweep: count how often the depth increases.
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> count_increases()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.chunk_every(3, 1, :discard)
    |> Enum.map(&Enum.sum/1)
    |> count_increases()
  end

  def count_increases(depths) do
    depths
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.count(fn [left, right] -> left < right end)
  end

  defp parse(input), do: input |> integers()
end
