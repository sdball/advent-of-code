defmodule Aoc.Y2024.Day03 do
  @moduledoc """
  https://adventofcode.com/2024/day/3

  Mull it over: pick the real `mul(a,b)` instructions out of corrupted
  memory. In part 2, `don't()` disables later `mul`s until a `do()`.
  """

  @mul ~r/mul\((\d+),(\d+)\)/
  @conditional ~r/don't\(\)|do\(\)|mul\((\d+),(\d+)\)/

  def part1(input) do
    @mul
    |> Regex.scan(input, capture: :all_but_first)
    |> Enum.map(&multiply/1)
    |> Enum.sum()
  end

  def part2(input) do
    @conditional
    |> Regex.scan(input)
    |> Enum.reduce({:enabled, 0}, fn
      ["don't()"], {_state, sum} -> {:disabled, sum}
      ["do()"], {_state, sum} -> {:enabled, sum}
      [_mul | args], {:enabled, sum} -> {:enabled, sum + multiply(args)}
      [_mul | _args], {:disabled, sum} -> {:disabled, sum}
    end)
    |> elem(1)
  end

  defp multiply([a, b]), do: String.to_integer(a) * String.to_integer(b)
end
