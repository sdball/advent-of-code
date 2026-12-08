defmodule Aoc.Y2026.Day08 do
  @moduledoc """
  https://adventofcode.com/2026/day/8
  """

  import Aoc.Parse

  def part1(input) do
    [seed, start, length] =
      input
      |> parse()

    generate(seed, start, length)
  end

  def generate(seed, start, length) do
    Stream.iterate(0, &(&1 + 1))
    |> Enum.reduce_while(seed, fn step, acc ->
      if step > start + length do
        {:halt, acc}
      else
        append = String.slice(acc, step, step + 1)
        {:cont, acc <> String.reverse(append)}
      end
    end)
    |> String.slice(start - 1, length)
  end

  def part2(input) do
    input
    |> parse()

    ""
  end

  defp parse(input) do
    [seed, start, length] =
      input
      |> lines()
      |> Enum.map(&extract/1)

    [seed, String.to_integer(start), String.to_integer(length)]
  end

  defp extract("Seed: " <> value), do: value
  defp extract("Password start: " <> value), do: value
  defp extract("Password length: " <> value), do: value
end
