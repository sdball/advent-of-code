defmodule Aoc.Y2026.Day07 do
  @moduledoc """
  https://adventofcode.com/2026/day/7
  """

  import Aoc.Parse

  def part1(input) do
    known =
      input
      |> parse()
      |> known_locations()

    case known["SHOVEL"] do
      {x, y} ->
        "#{x},#{y}"

      nil ->
        ""
    end
  end

  def part2(input) do
    known =
      input
      |> parse()
      |> known_locations()

    case known["X"] do
      {x, y} ->
        "#{x},#{y}"

      nil ->
        ""
    end
  end

  def parse(input) do
    input
    |> lines()
    |> Enum.map(&to_instruction/1)
    |> List.flatten()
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

  def to_instruction(line) do
    cond do
      String.contains?(line, "is at") ->
        [location, position] = String.split(line, " is at ")
        [x, y] = integers(position)
        {location, {:at, {x, y}}}

      String.contains?(line, "from") ->
        [location, offset, from] = String.split(line, [" is ", " from "])
        [dx, dy] = integers(offset)

        [
          {location, {:offset, from, {dx, dy}}},
          {from, {:offset, location, {-dx, -dy}}}
        ]

      String.contains?(line, "between") ->
        [location, a, b] = String.split(line, [" is between ", " and "])

        [
          {location, {:between, a, b}},
          {a, {:double, b, location}},
          {b, {:double, a, location}}
        ]

      true ->
        raise "unrecognized line: #{line}"
    end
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

  def eliminate({first_coef, _} = first, {second_coef, _} = second, name) do
    b1 = first_coef[name]
    b2 = second_coef[name]

    scaled_first = scale(first, b2)
    scaled_second = scale(second, -b1)

    add(scaled_first, scaled_second)
  end

  def known_locations(instructions) do
    known =
      for {location, {:at, point}} <- instructions, into: %{} do
        {location, point}
      end

    Stream.iterate(0, &(&1 + 1))
    |> Enum.reduce_while(known, fn _step, acc ->
      new_acc =
        for {location, instruction} <- instructions,
            !Map.has_key?(acc, location),
            # we only care about compute calls that generate a point
            point when point != nil <- [compute(acc, instruction)],
            into: acc do
          {location, point}
        end

      if length(Map.keys(new_acc)) == length(Map.keys(acc)) do
        {:halt, acc}
      else
        {:cont, new_acc}
      end
    end)
  end

  def compute(known, {:offset, from, offset}) do
    if start = known[from] do
      Aoc.Grid.move(start, offset)
    end
  end

  def compute(known, {:between, a, b}) do
    point_a = known[a]
    point_b = known[b]

    if point_a && point_b do
      {ax, ay} = point_a
      {bx, by} = point_b
      {div(ax + bx, 2), div(ay + by, 2)}
    end
  end

  def compute(known, {:double, a, b}) do
    point_a = known[a]
    point_b = known[b]

    if point_a && point_b do
      {ax, ay} = point_a
      {bx, by} = point_b
      offset = {bx - ax, by - ay}
      Aoc.Grid.move(point_b, offset)
    end
  end

  def compute(_known, _instruction), do: nil
end
