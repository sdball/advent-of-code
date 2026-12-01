defmodule Aoc.Y2024.Day08 do
  @moduledoc """
  https://adventofcode.com/2024/day/8
  """

  alias Aoc.Grid

  def part1(input) do
    {grid, antennas} = parse(input)

    for {_frequency, positions} <- antennas,
        {r1, c1} = a <- positions,
        {r2, c2} = b <- positions,
        a != b do
      {r2 + (r2 - r1), c2 + (c2 - c1)}
    end
    |> Enum.filter(&Map.has_key?(grid, &1))
    |> Enum.uniq()
    |> Enum.count()
  end

  def part2(input) do
    {grid, antennas} = parse(input)

    for {_frequency, positions} <- antennas,
        {r1, c1} = a <- positions,
        {r2, c2} = b <- positions,
        a != b,
        antinode <-
          Stream.iterate(b, fn {r, c} -> {r + (r2 - r1), c + (c2 - c1)} end)
          |> Enum.take_while(&Map.has_key?(grid, &1)) do
      antinode
    end
    |> Enum.uniq()
    |> Enum.count()
  end

  defp parse(input) do
    grid = Grid.parse(input)

    antennas =
      grid
      |> Enum.reject(fn {_pos, char} -> char == "." end)
      |> Enum.group_by(fn {_pos, char} -> char end, fn {pos, _char} -> pos end)

    {grid, antennas}
  end
end
