defmodule Aoc.Y2021.Day14 do
  @moduledoc """
  https://adventofcode.com/2021/day/14

  Extended polymerization. Each step inserts an element between every pair
  according to the rules, so the polymer roughly doubles in length each step;
  40 steps won't fit in memory. Instead count pairs: a pair `AB` with rule
  `AB -> C` becomes the pairs `AC` and `CB`.

  The template is padded with a trailing `0` so that every element is the
  left half of exactly one pair, and counting elements is counting the left
  halves.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> polymerize(10)

  def part2(input), do: input |> parse() |> polymerize(40)

  @doc "Most common minus least common element after `steps` steps."
  def polymerize({template, rules}, steps) do
    pairs = template |> Enum.chunk_every(2, 1, [0]) |> Enum.frequencies()

    {{_, least}, {_, most}} =
      1..steps
      |> Enum.reduce(pairs, fn _step, pairs -> insert(pairs, rules) end)
      |> Enum.group_by(fn {[left, _right], _count} -> left end, fn {_pair, count} -> count end)
      |> Enum.map(fn {element, counts} -> {element, Enum.sum(counts)} end)
      |> Enum.min_max_by(fn {_element, count} -> count end)

    most - least
  end

  def insert(pairs, rules) do
    Enum.reduce(pairs, %{}, fn {[left, right] = pair, count}, polymer ->
      case rules do
        %{^pair => insert} ->
          polymer
          |> Map.update([left, insert], count, &(&1 + count))
          |> Map.update([insert, right], count, &(&1 + count))

        %{} ->
          Map.update(polymer, pair, count, &(&1 + count))
      end
    end)
  end

  defp parse(input) do
    [template | rules] = lines(input)

    rules =
      Map.new(rules, fn rule ->
        [pair, <<insert>>] = String.split(rule, " -> ")
        {String.to_charlist(pair), insert}
      end)

    {String.to_charlist(template), rules}
  end
end
