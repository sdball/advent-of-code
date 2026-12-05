defmodule Aoc.Y2026.Day04 do
  @moduledoc """
  https://adventofcode.com/2026/day/4
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.map(&fewest_instructions/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.concat()
    |> fewest_instructions()
  end

  defp parse(input) do
    input
    |> lines()
    |> Enum.map(&chars/1)
  end

  defp fewest_instructions(barcode) do
    legible_colors =
      barcode
      |> Enum.with_index()
      |> Enum.reject(fn {color, _position} -> color == "?" end)

    Enum.find(1..length(barcode), &fits?(legible_colors, &1))
  end

  defp fits?(colors, instruction_count) do
    colors
    |> Enum.reduce_while(%{}, fn {color, position}, program ->
      instruction = Integer.mod(position, instruction_count)

      case program[instruction] do
        nil ->
          {:cont, Map.put(program, instruction, color)}

        ^color ->
          {:cont, program}

        _ ->
          {:halt, :conflict}
      end
    end)
    |> then(fn result -> result != :conflict end)
  end
end
