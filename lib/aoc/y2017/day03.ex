defmodule Aoc.Y2017.Day03 do
  @moduledoc """
  https://adventofcode.com/2017/day/3

  Spiral memory. Squares are numbered in a spiral outward from 1:

      17  16  15  14  13
      18   5   4   3  12
      19   6   1   2  11
      20   7   8   9  10
      21  22  23---> ...

  Part 1
  ======

  Data is carried back to square 1 along the Manhattan distance.

  Each ring of the spiral ends at an odd square (1, 9, 25, 49, ...). Walking
  backwards from the odd square at or above N, the distance to the center
  oscillates between the ring's CYCLE MAX and CYCLE MIN:

  - CYCLE MAX is two more than the distance of the odd square below N
  - an odd square's distance to 1 is sqrt(square) - 1, e.g. 25 -> 4
  - CYCLE MIN is CYCLE MAX / 2

  e.g. for the ring ending at 49: 49 (6), 48 (5), 47 (4), 46 (3), 45 (4), 44 (5), 43 (6)

  Part 2
  ======

  Stress test.

  Clear the grid and then store the value 1 in square 1. Then, in the same
  allocation order as shown above, store the sum of the values in all adjacent
  squares, including diagonals.

  - Square 1 starts with the value 1.
  - Square 2 has only one adjacent filled square (with value 1), so it also stores 1.
  - Square 3 has both of the above squares as neighbors and stores the sum of their values, 2.
  - Square 4 has all three of the aforementioned squares as neighbors and stores the sum of their values, 4.
  - Square 5 only has the first and fourth squares as neighbors, so it gets the value 5.

    147  142  133  122   59
    304    5    4    2   57
    330   10    1    1   54
    351   11   23   25   26
    362  747  806--->   ...


  """

  import Aoc.Parse

  def part1(input) do
    input
    |> integers()
    |> List.first()
    |> steps()
  end

  def part2(input) do
    target =
      input
      |> integers()
      |> List.first()

    fill_spiral_until(target)
  end

  def steps(1), do: 0

  def steps(position) do
    if odd_square?(position) do
      odd_square_steps_to_origin(position)
    else
      walk_ring(position)
    end
  end

  def fill_spiral_until(target) do
    seen = %{{0, 0} => 1, {0, 1} => 1}
    position = {0, 1}
    direction = Aoc.Grid.east()
    handle_fill_spiral_until(seen, position, direction, target)
  end

  defp handle_fill_spiral_until(seen, position, direction, target) do
    left_direction = Aoc.Grid.turn_left(direction)

    left = Aoc.Grid.move(position, left_direction)

    {new_position, new_direction} =
      if Map.has_key?(seen, left) do
        {Aoc.Grid.move(position, direction), direction}
      else
        {left, left_direction}
      end

    value =
      for pos <- Aoc.Grid.neighbors(new_position, :all), reduce: 0 do
        sum -> sum + Map.get(seen, pos, 0)
      end

    if value > target do
      value
    else
      new_seen = Map.put(seen, new_position, value)
      handle_fill_spiral_until(new_seen, new_position, new_direction, target)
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
