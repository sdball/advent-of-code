defmodule Aoc.Y2023.Day02 do
  @moduledoc """
  https://adventofcode.com/2023/day/2

  Cube conundrum. Each game reveals handfuls of red, green and blue cubes.
  Part 1 sums the ids of games possible with 12 red, 13 green and 14 blue.
  Part 2 sums the power (product) of the fewest cubes each game needs.
  """

  import Aoc.Parse

  @bag %{"red" => 12, "green" => 13, "blue" => 14}

  def part1(input) do
    for {id, pulls} <- parse(input),
        Enum.all?(pulls, fn {count, color} -> count <= @bag[color] end),
        reduce: 0 do
      sum -> sum + id
    end
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.map(fn {_id, pulls} -> pulls |> minimum_cubes() |> Map.values() |> Enum.product() end)
    |> Enum.sum()
  end

  def minimum_cubes(pulls) do
    Enum.reduce(pulls, %{}, fn {count, color}, fewest ->
      Map.update(fewest, color, count, &max(&1, count))
    end)
  end

  @doc """
  `{id, pulls}` per game, with every `{count, color}` from every handful.
  Which handful a pull came from doesn't matter for either part.
  """
  def parse(input) do
    for "Game " <> line <- lines(input) do
      {id, ": " <> handfuls} = Integer.parse(line)

      pulls =
        for [count, color] <- Regex.scan(~r/(\d+) (\w+)/, handfuls, capture: :all_but_first),
            do: {String.to_integer(count), color}

      {id, pulls}
    end
  end
end
