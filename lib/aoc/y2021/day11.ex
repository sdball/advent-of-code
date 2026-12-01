defmodule Aoc.Y2021.Day11 do
  @moduledoc """
  https://adventofcode.com/2021/day/11

  Dumbo octopuses. Each step every octopus gains 1 energy; above 9 it
  flashes, resets to 0, and gives energy to its 8 neighbors. An octopus
  flashes at most once a step.
  """

  alias Aoc.Grid

  def part1(input) do
    input
    |> parse()
    |> Stream.unfold(&step/1)
    |> Enum.take(100)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> Stream.unfold(&step/1)
    |> Enum.find_index(&(&1 == 100))
    |> Kernel.+(1)
  end

  @doc "Runs one step: `{flash_count, energy}`."
  def step(energy), do: step(Map.keys(energy), energy, MapSet.new())

  defp step([], energy, flashed), do: {MapSet.size(flashed), energy}

  defp step([point | points], energy, flashed) do
    level = energy[point]

    cond do
      is_nil(level) or point in flashed ->
        step(points, energy, flashed)

      level >= 9 ->
        step(
          Grid.neighbors(point, :all) ++ points,
          Map.put(energy, point, 0),
          MapSet.put(flashed, point)
        )

      true ->
        step(points, Map.put(energy, point, level + 1), flashed)
    end
  end

  defp parse(input), do: Grid.parse(input, &String.to_integer/1)
end
