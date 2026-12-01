defmodule Aoc.Y2022.Day02 do
  @moduledoc """
  https://adventofcode.com/2022/day/2

  Rock paper scissors strategy guide. The opponent plays `A`/`B`/`C`. In
  part 1 `X`/`Y`/`Z` is what we throw; in part 2 it's the outcome we need.

  A round scores our shape (1, 2 or 3) plus the outcome (0, 3 or 6).
  """

  import Aoc.Parse

  def part1(input) do
    input
    |> parse()
    |> Enum.map(fn [opponent, us] -> total(shape(opponent), shape(us)) end)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.map(fn [opponent, outcome] ->
      opponent = shape(opponent)
      total(opponent, throw(opponent, outcome(outcome)))
    end)
    |> Enum.sum()
  end

  def total(opponent, us), do: score(opponent, us) + value(us)

  def shape(char) when char in ["A", "X"], do: :rock
  def shape(char) when char in ["B", "Y"], do: :paper
  def shape(char) when char in ["C", "Z"], do: :scissors

  def outcome("X"), do: :lose
  def outcome("Y"), do: :draw
  def outcome("Z"), do: :win

  def value(:rock), do: 1
  def value(:paper), do: 2
  def value(:scissors), do: 3

  @doc "Our points for the outcome of a round."
  def score(same, same), do: 3
  def score(opponent, us), do: if(beats(us) == opponent, do: 6, else: 0)

  @doc "What we need to throw for an outcome."
  def throw(opponent, :draw), do: opponent
  def throw(opponent, :lose), do: beats(opponent)
  def throw(opponent, :win), do: Enum.find([:rock, :paper, :scissors], &(beats(&1) == opponent))

  @doc "The shape a shape beats."
  def beats(:rock), do: :scissors
  def beats(:paper), do: :rock
  def beats(:scissors), do: :paper

  defp parse(input), do: input |> lines() |> Enum.map(&String.split/1)
end
