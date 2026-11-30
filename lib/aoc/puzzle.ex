defmodule Aoc.Puzzle do
  @moduledoc """
  Naming conventions tying a year/day to its files and solution module.

    * solution: `lib/aoc/yYYYY/dayDD.ex` defining `Aoc.YYYYY.DayDD` with `part1/1` and `part2/1`
    * tests:    `test/aoc/yYYYY/dayDD_test.exs`
    * notebook: `notebooks/YYYY/dayDD.livemd` (optional)
    * input:    `inputs/YYYY/DD.txt` (gitignored, see `Aoc.Input`)
  """

  @root Path.expand("../..", __DIR__)

  def root, do: @root

  def pad(day), do: day |> Integer.to_string() |> String.pad_leading(2, "0")

  def module(year, day), do: Module.concat([Aoc, "Y#{year}", "Day#{pad(day)}"])

  def solution_path(year, day), do: Path.join(@root, "lib/aoc/y#{year}/day#{pad(day)}.ex")
  def test_path(year, day), do: Path.join(@root, "test/aoc/y#{year}/day#{pad(day)}_test.exs")
  def notebook_path(year, day), do: Path.join(@root, "notebooks/#{year}/day#{pad(day)}.livemd")

  def url(year, day), do: "https://adventofcode.com/#{year}/day/#{day}"

  @doc """
  Parses `[YEAR, DAY]` from task arguments. With no arguments, uses today's
  puzzle (US Eastern time) when it's December.
  """
  def from_args([year, day]), do: validate!(String.to_integer(year), String.to_integer(day))
  def from_args([]), do: today!()

  def from_args(other) do
    Mix.raise("expected YEAR DAY (or nothing, for today's puzzle), got: #{Enum.join(other, " ")}")
  end

  def today! do
    now = DateTime.add(DateTime.utc_now(), -5, :hour)

    if now.month == 12 and now.day <= 25 do
      {now.year, now.day}
    else
      Mix.raise("it isn't Advent of Code season; pass YEAR DAY explicitly")
    end
  end

  defp validate!(year, day) when year >= 2015 and day in 1..25, do: {year, day}
  defp validate!(year, day), do: Mix.raise("no such puzzle: #{year} day #{day}")
end
