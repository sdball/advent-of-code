defmodule Aoc.Y2015.Day01 do
  @moduledoc """
  https://adventofcode.com/2015/day/1

  Santa takes the elevator: `(` goes up a floor, `)` goes down one.
  """

  def part1(input) do
    input
    |> moves()
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> moves()
    |> Enum.reduce_while({_floor = 0, _step = 0}, fn move, {floor, step} ->
      floor = floor + move
      step = step + 1

      if floor == -1, do: {:halt, step}, else: {:cont, {floor, step}}
    end)
  end

  def moves(input) do
    for char <- input |> String.trim() |> String.to_charlist() do
      case char do
        ?( -> 1
        ?) -> -1
      end
    end
  end
end
