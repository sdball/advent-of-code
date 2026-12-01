defmodule Aoc.Y2022.Day08 do
  @moduledoc """
  https://adventofcode.com/2022/day/8

  Treetop tree house. A tree is visible if, in at least one direction, every
  tree between it and the edge is shorter. A tree's scenic score multiplies
  how far it can see in each direction: up to and including the first tree
  at least as tall as it.
  """

  alias Aoc.Grid

  def part1(input) do
    trees = parse(input)

    Enum.count(trees, fn {position, height} ->
      trees
      |> lines_of_sight(position)
      |> Enum.any?(fn line -> Enum.all?(line, &(&1 < height)) end)
    end)
  end

  def part2(input) do
    trees = parse(input)

    trees
    |> Enum.map(fn {position, _height} -> scenic_score(trees, position) end)
    |> Enum.max()
  end

  def scenic_score(trees, position) do
    height = trees[position]

    trees
    |> lines_of_sight(position)
    |> Enum.map(fn line ->
      case Enum.find_index(line, &(&1 >= height)) do
        nil -> length(line)
        blocked_at -> blocked_at + 1
      end
    end)
    |> Enum.product()
  end

  @doc "The heights of the trees in each direction, nearest first."
  def lines_of_sight(trees, position) do
    for direction <- [Grid.north(), Grid.east(), Grid.south(), Grid.west()] do
      position
      |> Grid.move(direction)
      |> Stream.iterate(&Grid.move(&1, direction))
      |> Stream.map(&trees[&1])
      |> Enum.take_while(&(&1 != nil))
    end
  end

  defp parse(input), do: Grid.parse(input, &String.to_integer/1)
end
