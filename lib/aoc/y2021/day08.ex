defmodule Aoc.Y2021.Day08 do
  @moduledoc """
  https://adventofcode.com/2021/day/8

  Seven segment search. Each display's wires are scrambled; work out which
  pattern is which digit from the ten unique patterns, then read the output.

  1, 4, 7 and 8 have unique segment counts. With those known:

    * 9 is the only remaining pattern containing all of 4
    * 2 is missing two of 4's segments
    * 3 differs from 2 by one segment
    * 5 differs from 3 by one segment
    * 0 has three segments beyond 7
    * 6 is what's left
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.flat_map(fn {_patterns, output} -> output end)
    |> Enum.count(&(length(&1) in [2, 3, 4, 7]))
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.map(fn {patterns, output} ->
      translation = unscramble(patterns)
      output |> Enum.map(&Map.fetch!(translation, &1)) |> Integer.undigits()
    end)
    |> Enum.sum()
  end

  @doc "Maps each (sorted) pattern to the digit it shows."
  def unscramble(patterns) do
    one = Enum.find(patterns, &(length(&1) == 2))
    four = Enum.find(patterns, &(length(&1) == 4))
    seven = Enum.find(patterns, &(length(&1) == 3))
    eight = Enum.find(patterns, &(length(&1) == 7))

    find = fn known, fun -> patterns |> Enum.reject(&(&1 in known)) |> Enum.find(fun) end

    nine = find.([one, four, seven, eight], &(four -- &1 == []))
    two = find.([one, four, seven, eight, nine], &(length(four -- &1) == 2))
    three = find.([one, two, four, seven, eight, nine], &(length(&1 -- two) == 1))
    five = find.([one, two, three, four, seven, eight, nine], &(length(&1 -- three) == 1))
    zero = find.([one, two, three, four, five, seven, eight, nine], &(length(&1 -- seven) == 3))
    six = find.([zero, one, two, three, four, five, seven, eight, nine], fn _ -> true end)

    [zero, one, two, three, four, five, six, seven, eight, nine]
    |> Enum.with_index()
    |> Map.new()
  end

  defp parse(input) do
    input
    |> lines()
    |> Enum.map(fn line ->
      [patterns, output] = String.split(line, " | ")
      {segments(patterns), segments(output)}
    end)
  end

  defp segments(words) do
    words |> String.split() |> Enum.map(&(&1 |> String.to_charlist() |> Enum.sort()))
  end
end
