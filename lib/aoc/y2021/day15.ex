defmodule Aoc.Y2021.Day15 do
  @moduledoc """
  https://adventofcode.com/2021/day/15

  Chiton: the lowest total risk path from the top left to the bottom right,
  where entering a position costs its risk level. Part 2 tiles the map 5x5,
  each tile's risk one higher than the tile above or to the left of it
  (wrapping from 9 back to 1).
  """

  alias Aoc.{Grid, Search}

  def part1(input), do: input |> parse() |> lowest_risk()

  def part2(input), do: input |> parse() |> enlarge(5) |> lowest_risk()

  def lowest_risk(risk) do
    {start, goal} = Grid.bounds(risk)
    {:ok, total, ^goal} = Search.dijkstra(start, &Grid.neighbors_in(risk, &1), &(&1 == goal))
    total
  end

  def enlarge(risk, scale) do
    {_, {max_row, max_col}} = Grid.bounds(risk)
    {height, width} = {max_row + 1, max_col + 1}

    for {{row, col}, level} <- risk,
        tile_row <- 0..(scale - 1),
        tile_col <- 0..(scale - 1),
        into: %{} do
      {{row + height * tile_row, col + width * tile_col},
       rem(level + tile_row + tile_col - 1, 9) + 1}
    end
  end

  defp parse(input), do: Grid.parse(input, &String.to_integer/1)
end
