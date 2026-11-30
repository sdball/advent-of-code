defmodule Aoc.Y2024.Day07 do
  @moduledoc """
  https://adventofcode.com/2024/day/7

  Bridge repair. Each equation is a test value and some numbers; can
  operators, evaluated left to right, combine the numbers into the test
  value? Part 1 has `+` and `*`; part 2 adds `||`, which concatenates digits.

  Every operator only makes the running total bigger, so a branch can stop
  as soon as it passes the test value.
  """

  import Aoc.Parse

  def part1(input), do: calibrate(input, [&+/2, &*/2])

  def part2(input), do: calibrate(input, [&+/2, &*/2, &concat/2])

  def calibrate(input, operators) do
    for [total | numbers] <- integer_lines(input),
        possible?(total, numbers, operators),
        reduce: 0 do
      sum -> sum + total
    end
  end

  def possible?(total, [first | rest], operators), do: possible?(total, first, rest, operators)

  defp possible?(total, acc, _rest, _operators) when acc > total, do: false
  defp possible?(total, acc, [], _operators), do: acc == total

  defp possible?(total, acc, [next | rest], operators) do
    Enum.any?(operators, &possible?(total, &1.(acc, next), rest, operators))
  end

  def concat(a, b), do: String.to_integer("#{a}#{b}")
end
