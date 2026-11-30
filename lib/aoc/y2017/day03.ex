defmodule Aoc.Y2017.Day03 do
  @moduledoc """
  https://adventofcode.com/2017/day/3

  Spiral memory. Squares are numbered in a spiral outward from 1:

      17  16  15  14  13
      18   5   4   3  12
      19   6   1   2  11
      20   7   8   9  10
      21  22  23---> ...

  Data is carried back to square 1 along the Manhattan distance.

  Each ring of the spiral ends at an odd square (1, 9, 25, 49, ...). Walking
  backwards from the odd square at or above N, the distance to the center
  oscillates between the ring's CYCLE MAX and CYCLE MIN:

    * CYCLE MAX is two more than the distance of the odd square below N
    * an odd square's distance to 1 is sqrt(square) - 1, e.g. 25 -> 4
    * CYCLE MIN is CYCLE MAX / 2

  e.g. for the ring ending at 49: 49 (6), 48 (5), 47 (4), 46 (3), 45 (4), 44 (5), 43 (6)
  """

  def part1(input), do: input |> String.trim() |> String.to_integer() |> steps()

  def steps(1), do: 0

  def steps(position) do
    if odd_square?(position) do
      odd_square_steps_to_origin(position)
    else
      walk_ring(position)
    end
  end

  defp walk_ring(position) do
    cycle_max = cycle_max(position)
    cycle_min = cycle_min(position)

    odd_square_above(position)..position//-1
    |> Enum.reduce_while({cycle_max, :down}, fn
      ^position, {steps, _direction} ->
        {:halt, steps}

      _n, {steps, :down} ->
        steps = steps - 1
        {:cont, {steps, if(steps == cycle_min, do: :up, else: :down)}}

      _n, {steps, :up} ->
        steps = steps + 1
        {:cont, {steps, if(steps == cycle_max, do: :down, else: :up)}}
    end)
  end

  def odd_square_below(position) do
    root = isqrt(position)
    if rem(root, 2) == 1, do: root * root, else: (root - 1) * (root - 1)
  end

  def odd_square_above(position) do
    root = isqrt(position)
    root = if root * root == position, do: root, else: root + 1
    if rem(root, 2) == 1, do: root * root, else: (root + 1) * (root + 1)
  end

  def odd_square_steps_to_origin(odd_square) do
    unless odd_square?(odd_square), do: raise(ArgumentError, "#{odd_square} is not an odd square")
    isqrt(odd_square) - 1
  end

  def cycle_max(position), do: odd_square_steps_to_origin(odd_square_below(position)) + 2

  def cycle_min(position), do: div(cycle_max(position), 2)

  defp odd_square?(n), do: rem(n, 2) == 1 and isqrt(n) * isqrt(n) == n

  defp isqrt(n), do: n |> :math.sqrt() |> floor()
end
