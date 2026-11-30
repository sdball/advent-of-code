defmodule Aoc.Y2021.Day12 do
  @moduledoc """
  https://adventofcode.com/2021/day/12

  Passage pathing: count the paths from `start` to `end` through the caves.
  Big (uppercase) caves can be visited any number of times. Small caves can
  be visited once, except that in part 2 one small cave may be visited twice.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> count_paths(_twice_used? = true)

  def part2(input), do: input |> parse() |> count_paths(_twice_used? = false)

  def count_paths(caves, twice_used?) do
    count_paths(caves, "start", MapSet.new(), twice_used?)
  end

  defp count_paths(_caves, "end", _visited, _twice_used?), do: 1

  defp count_paths(caves, cave, visited, twice_used?) do
    caves
    |> Map.get(cave, [])
    |> Enum.map(fn next ->
      cond do
        not small?(next) -> count_paths(caves, next, visited, twice_used?)
        next not in visited -> count_paths(caves, next, MapSet.put(visited, next), twice_used?)
        not twice_used? -> count_paths(caves, next, visited, true)
        true -> 0
      end
    end)
    |> Enum.sum()
  end

  defp small?(cave), do: cave == String.downcase(cave)

  @doc "Each cave's exits. Nothing leads back into `start`, and nothing leaves `end`."
  def parse(input) do
    input
    |> lines()
    |> Enum.flat_map(fn line ->
      [a, b] = String.split(line, "-")
      [{a, b}, {b, a}]
    end)
    |> Enum.reject(fn {from, to} -> from == "end" or to == "start" end)
    |> Enum.group_by(fn {from, _to} -> from end, fn {_from, to} -> to end)
  end
end
