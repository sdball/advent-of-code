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

  # Each equation is a map of name => coefficient, read as "sum = 0".
  # :constant is the coefficient on an implicit 1 value
  # That way add/scale/eliminate treat it like any other variable term
  # B - M = 4
  # becomes
  # %{"B" => 1, "M" => -1, constant: -4}
  def to_equation(line, axis) do
    cond do
      String.contains?(line, "is at") ->
        [location, position] = String.split(line, " is at ")
        [x, y] = integers(position)
        value = if axis == :x, do: x, else: y

        equation(%{location => 1, :constant => -value})

      String.contains?(line, "from") ->
        [location, offset, from] = String.split(line, [" is ", " from "])
        [dx, dy] = integers(offset)
        delta = if axis == :x, do: dx, else: dy

        equation(%{location => 1, from => -1, :constant => -delta})

      String.contains?(line, "between") ->
        [location, a, b] = String.split(line, [" is between ", " and "])
        equation(%{location => 2, a => -1, b => -1})

      true ->
        raise "unrecognized line: #{line}"
    end
  end

  def solve(equations, target) do
    to_eliminate =
      equations
      |> Enum.flat_map(&Map.keys/1)
      |> Enum.uniq()
      |> Enum.reject(&(&1 in [target, :constant]))

    to_eliminate
    |> Enum.reduce(equations, fn location, acc ->
      {does_have, does_not_have} =
        Enum.split_with(acc, fn equation ->
          Map.has_key?(equation, location)
        end)

      case does_have do
        [pick | others] ->
          eliminated = Enum.map(others, &eliminate(pick, &1, location))
          Enum.concat(does_not_have, eliminated)

        [] ->
          acc
      end
    end)
    |> Enum.find(fn equation ->
      Map.has_key?(equation, target)
    end)
    |> case do
      nil ->
        nil

      # coefficient * target + constant = 0
      %{^target => coefficient} = equation ->
        div(-Map.get(equation, :constant, 0), coefficient)
    end
  end

  def eliminate(first, second, name) do
    b1 = first[name]
    b2 = second[name]

    scaled_first = scale(first, b2)
    scaled_second = scale(second, -b1)

    add(scaled_first, scaled_second)
  end

  @doc """
    iex> scale(%{"B" => 1, "M" => -1, constant: -4}, -1)
    %{"B" => -1, "M" => 1, constant: 4}
  """
  def scale(equation, factor) do
    Map.new(equation, fn {name, value} -> {name, value * factor} end)
  end

  @doc """
    iex> add(%{"M" => 2, "B" => -1}, %{"B" => 1, "M" => -1, constant: -4})
    %{"M" => 1, constant: -4}

    iex> add(%{"A" => 1}, %{"B" => 1})
    %{"A" => 1, "B" => 1}

    iex> add(%{"A" => 1, constant: -1}, %{"A" => -1, constant: 1})
    %{}
  """
  def add(first, second) do
    first
    |> Map.merge(second, fn _name, x, y -> x + y end)
    |> equation()
  end

  # A missing name has coefficient 0, so drop any zero terms.
  defp equation(terms) do
    Map.reject(terms, fn {_name, value} -> value == 0 end)
  end
end
