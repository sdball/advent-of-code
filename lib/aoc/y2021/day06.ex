defmodule Aoc.Y2021.Day06 do
  @moduledoc """
  https://adventofcode.com/2021/day/6

  Lanternfish. Each fish has a timer; at 0 it resets to 6 and spawns a new
  fish with timer 8. Modeling every fish blows up, so track how many fish
  have each timer value (a 9-tuple) and rotate it once per day.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> simulate(80)

  def part2(input), do: input |> parse() |> simulate(256)

  @doc "How many fish there are after `days`."
  def simulate(timers, days) do
    counts = Enum.frequencies(timers)

    0..8
    |> Enum.map(&Map.get(counts, &1, 0))
    |> List.to_tuple()
    |> Stream.iterate(&next_day/1)
    |> Enum.at(days)
    |> Tuple.sum()
  end

  def next_day({t0, t1, t2, t3, t4, t5, t6, t7, t8}),
    do: {t1, t2, t3, t4, t5, t6, t7 + t0, t8, t0}

  defp parse(input), do: integers(input)
end
