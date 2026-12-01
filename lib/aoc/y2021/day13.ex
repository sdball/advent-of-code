defmodule Aoc.Y2021.Day13 do
  @moduledoc """
  https://adventofcode.com/2021/day/13

  Transparent origami: fold a sheet of dots along lines. Folding along
  `x = n` maps `x` to `n - |x - n|` (and likewise for `y`).

  Part 2's answer is eight capital letters spelled out by the dots, so
  `part2/1` returns the folded sheet drawn with `#` and `.` to read by eye.
  """

  import Aoc.Parse

  def part1(input) do
    {dots, [fold | _folds]} = parse(input)

    dots
    |> fold(fold)
    |> Enum.uniq()
    |> length()
  end

  def part2(input) do
    {dots, folds} = parse(input)

    folds
    |> Enum.reduce(dots, &fold(&2, &1))
    |> render()
  end

  def fold(dots, {:x, line}), do: Enum.map(dots, fn {x, y} -> {line - abs(x - line), y} end)
  def fold(dots, {:y, line}), do: Enum.map(dots, fn {x, y} -> {x, line - abs(y - line)} end)

  def render(dots) do
    dots = MapSet.new(dots)
    {width, _} = Enum.max_by(dots, &elem(&1, 0))
    {_, height} = Enum.max_by(dots, &elem(&1, 1))

    Enum.map_join(0..height, "\n", fn y ->
      Enum.map_join(0..width, fn x -> if {x, y} in dots, do: "#", else: "." end)
    end)
  end

  defp parse(input) do
    [dots, folds] = paragraphs(input)

    dots = dots |> integer_lines() |> Enum.map(&List.to_tuple/1)

    folds =
      for "fold along " <> fold <- lines(folds) do
        [axis, line] = String.split(fold, "=")
        {String.to_existing_atom(axis), String.to_integer(line)}
      end

    {dots, folds}
  end
end
