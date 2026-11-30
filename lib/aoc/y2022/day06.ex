defmodule Aoc.Y2022.Day06 do
  @moduledoc """
  https://adventofcode.com/2022/day/6

  Tuning trouble: find where the first run of N distinct characters ends,
  4 for a start-of-packet marker and 14 for a start-of-message marker.
  """

  def part1(input), do: marker(input, 4)

  def part2(input), do: marker(input, 14)

  @doc "How many characters are read before the first run of `window` distinct characters ends."
  def marker(input, window) do
    input
    |> String.trim()
    |> String.to_charlist()
    |> Enum.chunk_every(window, 1, :discard)
    |> Enum.find_index(&(&1 |> Enum.uniq() |> length() == window))
    |> Kernel.+(window)
  end
end
