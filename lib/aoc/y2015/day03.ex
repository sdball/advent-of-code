defmodule Aoc.Y2015.Day03 do
  @moduledoc """
  https://adventofcode.com/2015/day/3

  Santa delivers presents on an infinite grid following `^v<>` moves. In part
  2 Santa and Robo-Santa take turns following the moves.
  """

  def part1(input) do
    input
    |> parse()
    |> deliver()
    |> Enum.uniq()
    |> Enum.count()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.with_index()
    |> Enum.group_by(fn {_move, index} -> rem(index, 2) end, fn {move, _index} -> move end)
    |> Enum.flat_map(fn {_santa, moves} -> deliver(moves) end)
    |> Enum.uniq()
    |> Enum.count()
  end

  @doc "Every house visited, starting with the one at the origin."
  def deliver(moves) do
    Enum.scan(moves, {0, 0}, fn {dx, dy}, {x, y} -> {x + dx, y + dy} end)
    |> then(&[{0, 0} | &1])
  end

  defp parse(input) do
    for char <- input |> String.trim() |> String.to_charlist() do
      case char do
        ?^ -> {0, 1}
        ?v -> {0, -1}
        ?< -> {-1, 0}
        ?> -> {1, 0}
      end
    end
  end
end
