defmodule Aoc.Y2017.Day01 do
  @moduledoc """
  https://adventofcode.com/2017/day/1

  Inverse captcha: sum the digits that match the digit `offset` positions
  ahead, wrapping around the end of the list.
  """

  import Aoc.Parse

  def part1(input), do: captcha(input, fn _length -> 1 end)

  def part2(input), do: captcha(input, fn length -> div(length, 2) end)

  defp captcha(input, offset_fun) do
    list = digits(to_string(input))
    length = length(list)
    offset = offset_fun.(length)
    ahead = Stream.cycle(list) |> Stream.drop(offset) |> Enum.take(length)

    list
    |> Enum.zip(ahead)
    |> Enum.reduce(0, fn
      {same, same}, sum -> sum + same
      _, sum -> sum
    end)
  end
end
