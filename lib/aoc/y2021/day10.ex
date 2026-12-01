defmodule Aoc.Y2021.Day10 do
  @moduledoc """
  https://adventofcode.com/2021/day/10

  Syntax scoring for lines of brackets. Walk each line keeping a stack of the
  closers we expect: a mismatched closer means the line is corrupted, and
  whatever is left on the stack completes an incomplete line.
  """

  import Aoc.Parse

  @closer %{?( => ?), ?[ => ?], ?{ => ?}, ?< => ?>}
  @corrupted_points %{?) => 3, ?] => 57, ?} => 1197, ?> => 25137}
  @completion_points %{?) => 1, ?] => 2, ?} => 3, ?> => 4}

  def part1(input) do
    for line <- parse(input), {:corrupted, char} <- [check(line)] do
      @corrupted_points[char]
    end
    |> Enum.sum()
  end

  def part2(input) do
    scores =
      for line <- parse(input), {:incomplete, closers} <- [check(line)] do
        Enum.reduce(closers, 0, fn char, score -> score * 5 + @completion_points[char] end)
      end

    scores |> Enum.sort() |> Enum.at(div(length(scores), 2))
  end

  @doc "`:ok`, `{:corrupted, char}`, or `{:incomplete, closers_needed}`."
  def check(line, stack \\ [])
  def check([], []), do: :ok
  def check([], stack), do: {:incomplete, stack}
  def check([char | line], [char | stack]), do: check(line, stack)

  def check([char | line], stack) do
    case @closer do
      %{^char => closer} -> check(line, [closer | stack])
      _ -> {:corrupted, char}
    end
  end

  defp parse(input), do: input |> lines() |> Enum.map(&String.to_charlist/1)
end
