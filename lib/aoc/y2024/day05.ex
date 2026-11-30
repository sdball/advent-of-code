defmodule Aoc.Y2024.Day05 do
  @moduledoc """
  https://adventofcode.com/2024/day/5

  Print queue. Rules `X|Y` say page X must print before page Y whenever an
  update has both. Part 1 sums the middle pages of the updates already in
  order; part 2 puts the others in order and sums their middle pages.
  """

  import Aoc.Parse

  def part1(input) do
    {rules, updates} = parse(input)

    updates
    |> Enum.filter(&ordered?(&1, rules))
    |> Enum.map(&middle/1)
    |> Enum.sum()
  end

  def part2(input) do
    {rules, updates} = parse(input)

    updates
    |> Enum.reject(&ordered?(&1, rules))
    |> Enum.map(&reorder(&1, rules))
    |> Enum.map(&middle/1)
    |> Enum.sum()
  end

  @doc "No rule puts a later page before an earlier one."
  def ordered?(pages, rules) do
    pages
    |> pairs()
    |> Enum.all?(fn {earlier, later} -> {later, earlier} not in rules end)
  end

  @doc """
  Sorts the pages by the rules. Every pair of pages in an update has a rule,
  so the rules work as a sort order.
  """
  def reorder(pages, rules), do: Enum.sort(pages, &({&1, &2} in rules))

  def middle(pages), do: Enum.at(pages, div(length(pages), 2))

  defp pairs([]), do: []
  defp pairs([page | rest]), do: Enum.map(rest, &{page, &1}) ++ pairs(rest)

  @doc "`{rules, updates}`, with the rules as a set of `{before, after}`."
  def parse(input) do
    [rules, updates] = paragraphs(input)

    rules =
      rules
      |> integer_lines()
      |> MapSet.new(fn [before, later] -> {before, later} end)

    {rules, integer_lines(updates)}
  end
end
