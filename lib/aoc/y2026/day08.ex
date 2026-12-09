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
    if position <= seed_length do
      0
    else
      # why square root? the steps stack into a staircase
      #
      # step 1:  # 
      # step 2:  # #
      # step 3:  # # #
      # step 4:  # # # #
      # step 5:  # # # # #
      # step 6:  # # # # # #
      #
      # If we double that staircase we get a rectangle with a side of
      # step and a side of (step + 1).
      #
      # step 1:  # O O O O O O
      # step 2:  # # O O O O O
      # step 3:  # # # O O O O
      # step 4:  # # # # O O O
      # step 5:  # # # # # O O
      # step 6:  # # # # # # O
      #
      # But we don't have the step yet, only the position.
      #
      # BUT if we take the position - seed length then that's how many
      # characters have been generated up to that position. i.e. half
      # of our staircase. But not _quite_ since we could have a partial
      # staircase for the step it's on. But that's ok because we only
      # need to get to an integer and the calculation we're about to
      # do is CLOSE ENOUGH to round.
      #
      # We also have a fuzzy point because we make a rectangle, not a
      # square. But we need a square root to get the length of the sides.
      # Luckily enough the result is also close enough that round can
      # still get to the correct integer answer.
      #
      # So to recap:
      # - figure out the number of generated characters
      # - (offset by the seed length but we just subtract that)
      # - double that to make roughly a square
      # - square root it to get the side length
      # - round that side length to an integer and that's the step!
      round(:math.sqrt((position - seed_length) * 2))
    end
  end

  @doc """
  Calculate how long the string will be after `step`

  e.g. consider a seed length of 5

  step 0: abcde              5
  step 1: abcdea             6
  step 2: abcdeacb           8
  step 3: abcdeacbedc       11
  step 4: abcdeacbedccaed   15

  How do we determine that? Like this!

  Each step adds its number to the total so it's that staircase pattern.

  At Step 4:

  O
  O O
  O O O
  O O O O

  We can make that staircase into a rectangle:

  O . . . .
  O O . . .
  O O O . .
  O O O O .

  Unlike step_for/2 we already know the sides of the rectangle:
  - one is the step length (e.g. 4 in the chart above)
  - the other is step length + 1 (e.g. a row count of O + . characters)

  So this one is easy: step * (step + 1) divided by 2 then offset by
  the seed length.
  """
  def generated_length(step, seed_length) do
    seed_length + div(step * (step + 1), 2)
  end

  @doc """
  Calulate the seed source for a given `position`.

  Basically (if we're past the seed) figure out each position's
  source from the seed string individually and then assemble them.

  How do we figure out the position in the source seed? We jump backwards
  from position to position until we land back in the seed!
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
