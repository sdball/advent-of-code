defmodule Aoc.Y2021.Day02 do
  @moduledoc """
  https://adventofcode.com/2021/day/2

  Dive! Steer the submarine with `forward`, `up` and `down` commands.
  """

  import Aoc.Parse

  def part1(input) do
    {depth, position} =
      input
      |> parse()
      |> Enum.reduce({_depth = 0, _position = 0}, fn
        {:forward, n}, {depth, position} -> {depth, position + n}
        {:up, n}, {depth, position} -> {depth - n, position}
        {:down, n}, {depth, position} -> {depth + n, position}
      end)

    depth * position
  end

  def part2(input) do
    {_aim, depth, position} =
      input
      |> parse()
      |> Enum.reduce({_aim = 0, _depth = 0, _position = 0}, fn
        {:forward, n}, {aim, depth, position} -> {aim, depth + aim * n, position + n}
        {:down, n}, {aim, depth, position} -> {aim + n, depth, position}
        {:up, n}, {aim, depth, position} -> {aim - n, depth, position}
      end)

    depth * position
  end

  defp parse(input) do
    input
    |> lines()
    |> Enum.map(fn
      "forward " <> n -> {:forward, String.to_integer(n)}
      "up " <> n -> {:up, String.to_integer(n)}
      "down " <> n -> {:down, String.to_integer(n)}
    end)
  end
end
