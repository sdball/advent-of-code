defmodule Aoc.Y2024.Day04 do
  @moduledoc """
  https://adventofcode.com/2024/day/4

  Ceres search. Part 1 counts `XMAS` in a word search, in any of the 8
  directions. Part 2 counts X-MASes: two diagonal `MAS`es crossing at their
  `A`, so it counts the `A`s that are the middle of two diagonal `MAS`es.
  """

  alias Aoc.Grid

  @all [{-1, -1}, {-1, 0}, {-1, 1}, {0, -1}, {0, 1}, {1, -1}, {1, 0}, {1, 1}]
  @diagonals [{-1, -1}, {-1, 1}, {1, -1}, {1, 1}]

  def part1(input) do
    input
    |> parse()
    |> find("XMAS", @all)
    |> length()
  end

  def part2(input) do
    input
    |> parse()
    |> find("MAS", @diagonals)
    |> Enum.map(fn [_m, a, _s] -> a end)
    |> Enum.frequencies()
    |> Enum.count(fn {_a, count} -> count == 2 end)
  end

  @doc "The positions of each letter of every match of `word`, in any of `directions`."
  def find(grid, word, directions) do
    letters = String.graphemes(word)

    for {start, _letter} <- grid,
        direction <- directions,
        positions = Enum.map(0..(length(letters) - 1), &Grid.move(start, direction, &1)),
        Enum.map(positions, &grid[&1]) == letters,
        do: positions
  end

  defp parse(input), do: Grid.parse(input)
end
