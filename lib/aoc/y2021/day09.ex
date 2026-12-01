defmodule Aoc.Y2021.Day09 do
  @moduledoc """
  https://adventofcode.com/2021/day/9

  Smoke basin. Low points are lower than every neighbor; basins flood out
  from each low point until they hit a 9.
  """

  alias Aoc.Grid

  def part1(input) do
    seafloor = parse(input)

    seafloor
    |> low_points()
    |> Enum.map(fn point -> seafloor[point] + 1 end)
    |> Enum.sum()
  end

  def part2(input) do
    seafloor = parse(input)

    seafloor
    |> low_points()
    |> Enum.map(fn point -> seafloor |> basin(point) |> MapSet.size() end)
    |> Enum.sort(:desc)
    |> Enum.take(3)
    |> Enum.product()
  end

  def low_points(seafloor) do
    for {point, depth} <- seafloor,
        Enum.all?(Grid.neighbors_in(seafloor, point), fn {_n, d} -> depth < d end),
        do: point
  end

  def basin(seafloor, point, seen \\ MapSet.new()) do
    depth = seafloor[point]

    if point in seen or depth in [9, nil] do
      seen
    else
      point
      |> Grid.neighbors()
      |> Enum.reduce(MapSet.put(seen, point), &basin(seafloor, &1, &2))
    end
  end

  defp parse(input), do: Grid.parse(input, &String.to_integer/1)
end
