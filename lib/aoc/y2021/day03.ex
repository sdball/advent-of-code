defmodule Aoc.Y2021.Day03 do
  @moduledoc """
  https://adventofcode.com/2021/day/3

  Binary diagnostic: power consumption from the most and least common bits in
  each position, then life support ratings by filtering on them.
  """

  import Aoc.Parse

  def part1(input) do
    report = parse(input)

    gamma =
      report
      |> columns()
      |> Enum.map(&most_common/1)
      |> Integer.undigits(2)

    epsilon =
      report
      |> columns()
      |> Enum.map(&(1 - most_common(&1)))
      |> Integer.undigits(2)

    gamma * epsilon
  end

  def part2(input) do
    report = parse(input)
    oxygen_generator_rating(report) * co2_scrubber_rating(report)
  end

  def oxygen_generator_rating(report), do: rating(report, 0, &==/2)

  def co2_scrubber_rating(report), do: rating(report, 0, &!=/2)

  # Keep the numbers whose bit at `position` matches (or, for CO2, doesn't
  # match) the most common bit there, until only one number is left.
  defp rating([number], _position, _keep?), do: Integer.undigits(number, 2)

  defp rating(report, position, keep?) do
    most_common = report |> Enum.map(&Enum.at(&1, position)) |> most_common()

    report
    |> Enum.filter(&keep?.(Enum.at(&1, position), most_common))
    |> rating(position + 1, keep?)
  end

  # Ties go to 1.
  defp most_common(bits) do
    freq = Enum.frequencies(bits)
    if Map.get(freq, 0, 0) <= Map.get(freq, 1, 0), do: 1, else: 0
  end

  defp columns(report), do: report |> Enum.zip() |> Enum.map(&Tuple.to_list/1)

  defp parse(input), do: input |> lines() |> Enum.map(&digits/1)
end
