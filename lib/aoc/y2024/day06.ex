defmodule Aoc.Y2024.Day06 do
  @moduledoc """
  https://adventofcode.com/2024/day/6

  Guard Gallivant. The guard walks forward, turning right at each obstacle,
  until leaving the map. Part 1 counts the positions visited. Part 2 counts
  the single obstacles that would trap the guard in a loop, which is noticed
  when the guard is somewhere it has already been, facing the same way.

  A new obstacle only matters on the guard's original path, so only those
  positions are tried.
  """

  alias Aoc.Grid

  def part1(input) do
    {map, start} = parse(input)
    {:left, visited} = patrol(map, start)
    visited |> MapSet.new(fn {position, _facing} -> position end) |> MapSet.size()
  end

  def part2(input) do
    {map, start} = parse(input)
    {:left, visited} = patrol(map, start)

    visited
    |> MapSet.new(fn {position, _facing} -> position end)
    |> MapSet.delete(start)
    |> Task.async_stream(&patrol(Map.put(map, &1, "#"), start), ordered: false)
    |> Enum.count(&match?({:ok, {:loop, _}}, &1))
  end

  @doc "Walks the guard from `start`: `{:left, visited}` or `{:loop, visited}`."
  def patrol(map, start), do: patrol(map, start, Grid.north(), MapSet.new())

  defp patrol(map, position, facing, visited) do
    if {position, facing} in visited do
      {:loop, visited}
    else
      visited = MapSet.put(visited, {position, facing})
      ahead = Grid.move(position, facing)

      case map do
        %{^ahead => "#"} -> patrol(map, position, Grid.turn_right(facing), visited)
        %{^ahead => _} -> patrol(map, ahead, facing, visited)
        %{} -> {:left, visited}
      end
    end
  end

  def parse(input) do
    map = Grid.parse(input)
    {map, Grid.find(map, "^")}
  end
end
