defmodule Aoc.Y2022.Day01 do
  @moduledoc """
  https://adventofcode.com/2022/day/1

  Calorie counting: each elf's snacks are a blank-line separated group.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> Enum.max()

  def part2(input) do
    input
    |> parse()
    |> Enum.sort(:desc)
    |> Enum.take(3)
    |> Enum.sum()
  end

  @doc "Total calories carried by each elf."
  def parse(input) do
    input
    |> paragraphs()
    |> Enum.map(&(&1 |> integers() |> Enum.sum()))
  end
end
