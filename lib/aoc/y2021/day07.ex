defmodule Aoc.Y2021.Day07 do
  @moduledoc """
  https://adventofcode.com/2021/day/7

  Align the crab submarines on one position for the least fuel. In part 1
  each step costs 1; in part 2 the nth step costs n, so moving `d` costs the
  triangular number `d * (d + 1) / 2`.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> cheapest(& &1)

  def part2(input), do: input |> parse() |> cheapest(&div(&1 * (&1 + 1), 2))

  @doc "The least total fuel to align every crab, given the fuel cost of moving a distance."
  def cheapest(crabs, cost) do
    {min, max} = Enum.min_max(crabs)

    min..max
    |> Enum.map(fn target -> crabs |> Enum.map(&cost.(abs(&1 - target))) |> Enum.sum() end)
    |> Enum.min()
  end

  defp parse(input), do: integers(input)
end
