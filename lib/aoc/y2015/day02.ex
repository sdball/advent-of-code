defmodule Aoc.Y2015.Day02 do
  @moduledoc """
  https://adventofcode.com/2015/day/2

  Wrapping paper and ribbon for presents given as `LxWxH`.
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.map(&paper/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.map(&ribbon/1)
    |> Enum.sum()
  end

  @doc "Surface area plus the area of the smallest side as slack."
  def paper([l, w, h]) do
    sides = [l * w, w * h, h * l]
    Enum.sum(sides) * 2 + Enum.min(sides)
  end

  @doc "The smallest perimeter to wrap it, plus the volume for the bow."
  def ribbon(dimensions) do
    wrapping =
      dimensions
      |> Enum.sort()
      |> Enum.take(2)
      |> Enum.sum()
      |> Kernel.*(2)

    wrapping + Enum.product(dimensions)
  end

  defp parse(input), do: integer_lines(input)
end
