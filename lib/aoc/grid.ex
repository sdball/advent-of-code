defmodule Aoc.Grid do
  @moduledoc """
  2D grids as plain maps of `{row, col} => value`.

  Row 0 is the top line of the input; rows grow downward and columns grow to
  the right, so "north" is `{-1, 0}`.
  """

  @type position :: {integer(), integer()}
  @type t :: %{position() => any()}

  @north {-1, 0}
  @east {0, 1}
  @south {1, 0}
  @west {0, -1}

  def north, do: @north
  def east, do: @east
  def south, do: @south
  def west, do: @west

  @cardinal [@north, @east, @south, @west]
  @diagonal [{-1, -1}, {-1, 1}, {1, 1}, {1, -1}]

  @doc """
  Parses text into a grid. `mapper` transforms each character (a one-char string).

      iex> Aoc.Grid.parse("ab\\ncd\\n")
      %{{0, 0} => "a", {0, 1} => "b", {1, 0} => "c", {1, 1} => "d"}

      iex> Aoc.Grid.parse("12\\n", &String.to_integer/1)
      %{{0, 0} => 1, {0, 1} => 2}
  """
  def parse(input, mapper \\ & &1) do
    for {line, row} <- input |> String.split(["\r\n", "\n"], trim: true) |> Enum.with_index(),
        {char, col} <- line |> String.graphemes() |> Enum.with_index(),
        into: %{} do
      {{row, col}, mapper.(char)}
    end
  end

  @doc """
  `{{min_row, min_col}, {max_row, max_col}}` covering every key.

      iex> Aoc.Grid.bounds(%{{0, 0} => 1, {2, 5} => 1})
      {{0, 0}, {2, 5}}
  """
  def bounds(grid) do
    {rows, cols} = grid |> Map.keys() |> Enum.unzip()
    {{Enum.min(rows), Enum.min(cols)}, {Enum.max(rows), Enum.max(cols)}}
  end

  @doc """
  First position holding `value`, or `nil`.

      iex> Aoc.Grid.parse("..\\n.^\\n") |> Aoc.Grid.find("^")
      {1, 1}
  """
  def find(grid, value) do
    Enum.find_value(grid, fn
      {pos, ^value} -> pos
      _ -> nil
    end)
  end

  @doc """
  Every position holding `value`, sorted.

      iex> Aoc.Grid.parse("#.\\n.#\\n") |> Aoc.Grid.find_all("#")
      [{0, 0}, {1, 1}]
  """
  def find_all(grid, value) do
    for({pos, ^value} <- grid, do: pos) |> Enum.sort()
  end

  @doc """
  Adds two positions/vectors.

      iex> Aoc.Grid.move({2, 3}, Aoc.Grid.north())
      {1, 3}

      iex> Aoc.Grid.move({2, 3}, {0, 1}, 4)
      {2, 7}
  """
  def move({r, c}, {dr, dc}, times \\ 1), do: {r + dr * times, c + dc * times}

  @doc """
  The 4 orthogonal neighbors (`:cardinal`, default) or all 8 (`:all`) of a position.

      iex> Aoc.Grid.neighbors({0, 0})
      [{-1, 0}, {0, 1}, {1, 0}, {0, -1}]
  """
  def neighbors(pos, kind \\ :cardinal)
  def neighbors(pos, :cardinal), do: Enum.map(@cardinal, &move(pos, &1))
  def neighbors(pos, :all), do: Enum.map(@cardinal ++ @diagonal, &move(pos, &1))

  @doc """
  Neighbors that exist in the grid, as `{position, value}` pairs.

      iex> Aoc.Grid.parse("ab\\ncd\\n") |> Aoc.Grid.neighbors_in({0, 0})
      [{{0, 1}, "b"}, {{1, 0}, "c"}]
  """
  def neighbors_in(grid, pos, kind \\ :cardinal) do
    for n <- neighbors(pos, kind), Map.has_key?(grid, n), do: {n, Map.fetch!(grid, n)}
  end

  @doc """
      iex> Aoc.Grid.turn_right(Aoc.Grid.north())
      {0, 1}

      iex> Aoc.Grid.turn_left(Aoc.Grid.north())
      {0, -1}
  """
  def turn_right({dr, dc}), do: {dc, -dr}
  def turn_left({dr, dc}), do: {-dc, dr}

  @doc """
  The opposite direction.

      iex> Aoc.Grid.reverse(Aoc.Grid.east())
      {0, -1}
  """
  def reverse({dr, dc}), do: {-dr, -dc}

  @doc "Manhattan distance between two positions."
  def manhattan({r1, c1}, {r2, c2}), do: abs(r1 - r2) + abs(c1 - c2)

  @doc """
  Renders a grid back to text. `mapper` turns each value into a string;
  positions missing from the grid render as `blank`.

      iex> Aoc.Grid.parse("ab\\ncd\\n") |> Aoc.Grid.render()
      "ab\\ncd"
  """
  def render(grid, mapper \\ &to_string/1, blank \\ " ") do
    {{min_r, min_c}, {max_r, max_c}} = bounds(grid)

    Enum.map_join(min_r..max_r, "\n", fn r ->
      Enum.map_join(min_c..max_c, fn c ->
        case Map.fetch(grid, {r, c}) do
          {:ok, value} -> mapper.(value)
          :error -> blank
        end
      end)
    end)
  end
end
