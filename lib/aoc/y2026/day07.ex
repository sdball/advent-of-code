defmodule Aoc.Y2026.Day07 do
  @moduledoc """
  https://adventofcode.com/2026/day/7
  """

  import Aoc.Parse

  def part1(input) do
    x = input |> equations(:x) |> solve("SHOVEL")
    y = input |> equations(:y) |> solve("SHOVEL")

    if x && y do
      "#{x},#{y}"
    else
      ""
    end
  end

  def part2(input) do
    x = input |> equations(:x) |> solve("X")
    y = input |> equations(:y) |> solve("X")

    if x && y do
      "#{x},#{y}"
    else
      ""
    end
  end

  def equations(input, axis) do
    input
    |> lines()
    |> Enum.map(fn line ->
      to_equation(line, axis)
    end)
  end

  def to_equation(line, axis) do
    cond do
      String.contains?(line, "is at") ->
        [location, position] = String.split(line, " is at ")
        [x, y] = integers(position)

        if axis == :x do
          {%{location => 1}, x}
        else
          {%{location => 1}, y}
        end

      String.contains?(line, "from") ->
        [location, offset, from] = String.split(line, [" is ", " from "])
        [dx, dy] = integers(offset)

        if axis == :x do
          {%{location => 1, from => -1}, dx}
        else
          {%{location => 1, from => -1}, dy}
        end

      String.contains?(line, "between") ->
        [location, a, b] = String.split(line, [" is between ", " and "])
        {%{location => 2, a => -1, b => -1}, 0}

      true ->
        raise "unrecognized line: #{line}"
    end
  end

  def solve(equations, target) do
    to_eliminate =
      equations
      |> Enum.flat_map(fn {coef, _cons} -> coef |> Map.keys() end)
      |> Enum.uniq()
      |> Enum.reject(&(&1 == target))

    to_eliminate
    |> Enum.reduce(equations, fn location, acc ->
      {does_have, does_not} =
        Enum.split_with(acc, fn {coef, _cons} ->
          Map.has_key?(coef, location)
        end)

      case does_have do
        [pick | others] ->
          eliminated = Enum.map(others, &eliminate(pick, &1, location))
          Enum.concat(does_not, eliminated)

        [] ->
          acc
      end
    end)
    |> Enum.find(fn {coef, _cons} ->
      Map.has_key?(coef, target)
    end)
    |> case do
      nil ->
        nil

      {%{^target => coefficient}, constant} ->
        div(constant, coefficient)
    end
  end

  def eliminate({first_coef, _} = first, {second_coef, _} = second, name) do
    b1 = first_coef[name]
    b2 = second_coef[name]

    scaled_first = scale(first, b2)
    scaled_second = scale(second, -b1)

    add(scaled_first, scaled_second)
  end

  @doc """
    iex> scale({%{"B" => 1, "M" => -1}, 4}, -1)
    {%{"B" => -1, "M" => 1}, -4}
  """
  def scale(equation, factor) do
    {coef, cons} = equation

    scaled_coef = Map.new(coef, fn {name, value} -> {name, value * factor} end)
    scaled_cons = cons * factor

    {scaled_coef, scaled_cons}
  end

  @doc """
    iex> add({%{"M" => 2, "B" => -1}, 0}, {%{"B" => 1, "M" => -1}, 4})
    {%{"M" => 1}, 4}

    iex> add({%{"A" => 1}, 0}, {%{"B" => 1}, 0})
    {%{"A" => 1, "B" => 1}, 0}
  """
  def add(first, second) do
    {first_coef, first_cons} = first
    {second_coef, second_cons} = second

    new_coef =
      Map.merge(first_coef, second_coef, fn _name, x, y -> x + y end)
      |> Map.reject(fn {_key, value} -> value == 0 end)

    {new_coef, first_cons + second_cons}
  end
end
