defmodule Aoc.Y2022.Day04 do
  @moduledoc """
  https://adventofcode.com/2022/day/4

  Camp cleanup: pairs of section assignments. Count the pairs where one
  assignment fully contains the other (part 1), or where they overlap at all
  (part 2).
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> Enum.count(&complete_overlap?/1)

  def part2(input), do: input |> parse() |> Enum.count(&overlap?/1)

  def complete_overlap?([first1, last1, first2, last2]) do
    (first1 >= first2 and last1 <= last2) or (first2 >= first1 and last2 <= last1)
  end

  def overlap?([first1, last1, first2, last2]) do
    (first1 >= first2 and first1 <= last2) or (first2 >= first1 and first2 <= last1)
  end

  # Split on "-" ourselves: `integers/1` would read "2-4" as 2 and -4.
  defp parse(input) do
    input
    |> lines()
    |> Enum.map(fn line -> line |> String.split([",", "-"]) |> Enum.map(&String.to_integer/1) end)
  end
end
