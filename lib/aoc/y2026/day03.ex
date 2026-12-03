defmodule Aoc.Y2026.Day03 do
  @moduledoc """
  https://adventofcode.com/2026/day/3
  """

  def part1(input) do
    input
    |> parse()
    |> tree_positions()
    |> count_squares()
  end

  def part2(input) do
    input
    |> parse()
    |> tree_positions()
    |> count_squares_with_rotation()
  end

  defp parse(input) do
    input
    |> Aoc.Grid.parse()
  end

  defp tree_positions(input) do
    input
    |> Aoc.Grid.find_all("#")
  end

  defp count_squares(trees) do
    set = MapSet.new(trees)

    for {_row, row_trees} <- Enum.group_by(trees, fn {r, _c} -> r end),
        {r, c1} <- row_trees,
        {_r, c2} <- row_trees,
        c1 < c2,
        k = c2 - c1,
        MapSet.member?(set, {r + k, c1}),
        MapSet.member?(set, {r + k, c2}),
        reduce: 0 do
      count -> count + 1
    end
  end

  defp count_squares_with_rotation(trees) do
    set = MapSet.new(trees)

    hits =
      for p = {pr, pc} <- trees,
          q = {qr, qc} <- trees,
          p != q,
          offset = {qr - pr, qc - pc},
          turned = Aoc.Grid.turn_right(offset),
          MapSet.member?(set, Aoc.Grid.move(p, turned)),
          MapSet.member?(set, Aoc.Grid.move(q, turned)),
          reduce: 0 do
        count -> count + 1
      end

    # each square is found four times: once per side
    # div ensures we calculate an integer
    div(hits, 4)
  end
end
