defmodule Aoc.Y2022.Day03 do
  @moduledoc """
  https://adventofcode.com/2022/day/3

  Rucksack reorganization. Part 1: the item type in both compartments of a
  rucksack. Part 2: the badge item common to each group of three elves.
  Priorities are `a-z` = 1-26 and `A-Z` = 27-52.
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.map(fn rucksack -> Enum.split(rucksack, div(length(rucksack), 2)) end)
    |> Enum.map(fn {left, right} -> common([left, right]) end)
    |> Enum.map(&priority/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.chunk_every(3)
    |> Enum.map(&common/1)
    |> Enum.map(&priority/1)
    |> Enum.sum()
  end

  @doc "The one item type in every list."
  def common(lists) do
    [item] =
      lists
      |> Enum.map(&MapSet.new/1)
      |> Enum.reduce(&MapSet.intersection/2)
      |> MapSet.to_list()

    item
  end

  def priority(item) when item in ?a..?z, do: item - ?a + 1
  def priority(item) when item in ?A..?Z, do: item - ?A + 27

  defp parse(input), do: input |> lines() |> Enum.map(&String.to_charlist/1)
end
