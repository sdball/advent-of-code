defmodule Aoc.Y2023.Day01 do
  @moduledoc """
  https://adventofcode.com/2023/day/1

  Trebuchet?! Each line's calibration value is its first and last digit.

  In part 2 spelled-out digits count too, and they can overlap ("eightwo"
  is 8 then 2). Replacing each word with its digit while keeping the letters
  a neighboring word could share ("eight" -> "e8t") handles the overlaps.
  """

  import Aoc.Parse

  @words [
    {"one", "o1e"},
    {"two", "t2"},
    {"three", "t3e"},
    {"four", "4"},
    {"five", "5"},
    {"six", "6s"},
    {"seven", "7n"},
    {"eight", "e8t"},
    {"nine", "n9e"}
  ]

  def part1(input) do
    input
    |> lines()
    |> Enum.map(&calibration_value/1)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> lines()
    |> Enum.map(&spelled_to_digits/1)
    |> Enum.map(&calibration_value/1)
    |> Enum.sum()
  end

  def calibration_value(line) do
    digits = digits(line)
    List.first(digits) * 10 + List.last(digits)
  end

  def spelled_to_digits(line) do
    Enum.reduce(@words, line, fn {word, replacement}, line ->
      String.replace(line, word, replacement)
    end)
  end
end
