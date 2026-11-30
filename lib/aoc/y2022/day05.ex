defmodule Aoc.Y2022.Day05 do
  @moduledoc """
  https://adventofcode.com/2022/day/5

  Supply stacks. A crane moves crates between stacks; read the top crate of
  each stack at the end. The CrateMover 9000 (part 1) moves crates one at a
  time, reversing their order; the 9001 (part 2) moves them all at once.
  """

  import Aoc.Parse

  def part1(input), do: input |> parse() |> rearrange(&Enum.reverse/1) |> top_crates()

  def part2(input), do: input |> parse() |> rearrange(& &1) |> top_crates()

  @doc "Applies every step. `lift` orders the crates as they land on the new stack."
  def rearrange({stacks, steps}, lift) do
    Enum.reduce(steps, stacks, fn {count, from, to}, stacks ->
      {moving, rest} = Enum.split(stacks[from], count)
      %{stacks | from => rest, to => lift.(moving) ++ stacks[to]}
    end)
  end

  def top_crates(stacks) do
    stacks
    |> Enum.sort()
    |> Enum.map_join(fn {_number, [top | _]} -> top end)
  end

  @doc """
  `{stacks, steps}`. Stacks map each stack number to its crates, top first.
  Each step is `{count, from, to}`.
  """
  def parse(input) do
    # Not `paragraphs/1`: trimming the input would shift the first row of crates.
    [drawing, procedure] = input |> String.replace("\r\n", "\n") |> String.split("\n\n")

    stacks =
      for line <- String.split(drawing, "\n"),
          String.contains?(line, "["),
          {crate, column} <- line |> String.graphemes() |> Enum.with_index(),
          crate =~ ~r/[A-Z]/,
          reduce: %{} do
        stacks -> Map.update(stacks, div(column, 4) + 1, [crate], &(&1 ++ [crate]))
      end

    steps = procedure |> integer_lines() |> Enum.map(&List.to_tuple/1)

    {stacks, steps}
  end
end
