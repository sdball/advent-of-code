defmodule Aoc.Y2026.Day08 do
  @moduledoc """
  https://adventofcode.com/2026/day/8
  """

  import Aoc.Parse

  def part1(input) do
    [seed, start, length] =
      input
      |> parse()

    calculate(seed, start, length)
  end

  def part2(input) do
    [seed, start, length] =
      input
      |> parse()

    #                    million
    #                billion
    #            trillion
    security = 100_000_000_000_000
    calculate(seed, start + security, length)
  end

  @doc """
  Calculate the step that provides `position` from the `seed_length`.
  """
  def step_for(position, seed_length) do
    Stream.iterate(0, &(&1 + 1))
    |> Enum.reduce_while(seed_length, fn step, acc ->
      if acc >= position do
        {:halt, step}
      else
        {:cont, acc + step + 1}
      end
    end)
  end

  @doc """
  Calculate how long the string will be after `step`

  e.g. Step 2 from a seed length of 5

  step 0: abcde      5
  step 1: abcdea     6
  step 2: abcdeacb   8

  After step 2 the string length is 8.
  """
  def generated_length(step, seed_length) do
    if step == 0 do
      seed_length
    else
      seed_length + Enum.sum(1..step)
    end
  end

  @doc """
  Calulate the seed source for a given `position`.
  """
  def source(position, seed_length) when position <= seed_length do
    position
  end

  def source(position, seed_length) do
    step = step_for(position, seed_length)
    step_stop = generated_length(step, seed_length)
    offset = step_stop - position
    determined_source = step + offset

    if determined_source <= seed_length do
      determined_source
    else
      source(determined_source, seed_length)
    end
  end

  def generate(seed, start, length) do
    Stream.iterate(1, &(&1 + 1))
    |> Enum.reduce_while(seed, fn step, acc ->
      append = String.slice(acc, step - 1, step)
      new_word = acc <> String.reverse(append)

      if String.length(new_word) >= start + length - 1 do
        {:halt, new_word}
      else
        {:cont, new_word}
      end
    end)
    |> String.slice(start - 1, length)
  end

  @doc """
  Calculate the password without generating the entire string first.
  """
  def calculate(seed, start, length) do
    seed_length = String.length(seed)

    for position <- start..(start + length - 1) do
      source(position, seed_length)
    end
    |> Enum.map(&String.at(seed, &1 - 1))
    |> Enum.join("")
  end

  defp parse(input) do
    [seed, start, length] =
      input
      |> lines()
      |> Enum.map(&extract/1)

    [seed, String.to_integer(start), String.to_integer(length)]
  end

  defp extract("Seed: " <> value), do: value
  defp extract("Password start: " <> value), do: value
  defp extract("Password length: " <> value), do: value
end
