defmodule Aoc.Y2026.Day06 do
  @moduledoc """
  https://adventofcode.com/2026/day/6
  """

  import Aoc.Parse

  @anchors %{1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}}

  # -- PARTS --

  def part1(input) do
    input
    |> parse()
    |> find_center_light()
  end

  def part2(input, anchors \\ @anchors, target \\ 2026) do
    grid = parse(input)
    {a, b} = find_same_side_corners(grid)
    coordinates = assign_coordinates(grid, a, b)
    transform = find_transform(coordinates, anchors)
    {x, y} = place(coordinates, anchors, transform, target)
    "#{x},#{y}"
  end

  # -- INPUT --

  def parse(input) do
    input
    |> lines()
    |> Enum.flat_map(&connections/1)
    |> Enum.group_by(
      fn {left, _right} -> left end,
      fn {_left, right} -> right end
    )
  end

  @doc """
  Turn an input line into bidirectional connections.

     iex> connections("7-8")
     [{7,8}, {8,7}]

     iex> connections("6-9,8")
     [{6,9}, {9,6}, {6,8}, {8,6}]

     iex> connections("1-4,6")
     [{1,4}, {4,1}, {1,6}, {6,1}]

     iex> connections("5-7,6,2")
     [{5,7}, {7,5}, {5,6}, {6,5}, {5,2}, {2,5}]

     iex> connections("9-2,4")
     [{9,2}, {2,9}, {9,4}, {4,9}]

     iex> connections("3-1")
     [{3,1}, {1,3}]

     iex> connections("8-3")
     [{8,3}, {3,8}]
  """
  def connections(line) do
    [light, connections] = String.split(line, "-")
    light = String.to_integer(light)

    connections =
      connections
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)

    Enum.flat_map(connections, fn connection ->
      [{light, connection}, {connection, light}]
    end)
  end

  # -- PART 1 --

  defp find_center_light(grid) when map_size(grid) == 1 do
    [light] = Map.keys(grid)
    light
  end

  defp find_center_light(grid) when map_size(grid) > 1 do
    grid
    |> peel()
    |> find_center_light()
  end

  def peel(grid) do
    peeled =
      for {light, connections} <- grid, length(connections) == 4, into: %{} do
        {light, connections}
      end

    for {light, connections} <- peeled, into: %{} do
      remaining =
        connections
        |> Enum.filter(fn connection ->
          Map.has_key?(peeled, connection)
        end)

      {light, remaining}
    end
  end

  # -- PART 2 --

  def corners(grid) do
    for {light, connections} <- grid, length(connections) == 2 do
      light
    end
    |> Enum.sort()
  end

  def find_same_side_corners(grid) do
    [first | others] = corners(grid)
    distances_from_first = distances(grid, first)
    other = Enum.min_by(others, fn corner -> distances_from_first[corner] end)
    {first, other}
  end

  def distances(grid, light) do
    Aoc.Search.distances(light, &Map.fetch!(grid, &1))
  end

  # replaced with Aoc.Search.distances
  # ---
  # def distances(grid, light) do
  #   init = %{
  #     distances: %{light => 0},
  #     frontier: MapSet.new(grid[light])
  #   }
  #
  #   Stream.iterate(1, &(&1 + 1))
  #   |> Enum.reduce_while(init, fn step, state ->
  #     new_frontier =
  #       Enum.flat_map(state.frontier, fn light ->
  #         grid[light]
  #       end)
  #       |> Enum.reject(&Map.has_key?(state.distances, &1))
  #       |> Enum.uniq()
  #
  #     new_distances =
  #       Enum.reduce(state.frontier, state.distances, fn light, acc ->
  #         Map.put(acc, light, step)
  #       end)
  #
  #     if length(new_frontier) == 0 do
  #       {:halt, new_distances}
  #     else
  #       {:cont, %{state | frontier: new_frontier, distances: new_distances}}
  #     end
  #   end)
  # end

  def assign_coordinates(grid, a, b) do
    distances_a = distances(grid, a)
    distances_b = distances(grid, b)
    span = distances_a[b]

    for {light, _connections} <- grid, into: %{} do
      da = distances_a[light]
      db = distances_b[light]
      row = div(da + db - span, 2)
      column = div(da - db + span, 2)
      {light, {row, column}}
    end
  end

  @doc """
  Calculate the offset between two points.

    iex> offset({0,0}, {1,4})
    {1, 4}

    iex> offset({1,4}, {0,0})
    {-1, -4}
  """
  def offset({r1, c1}, {r2, c2}), do: {r2 - r1, c2 - c1}

  @doc """
  Mirror an offset.

    iex>mirror({1,4})
    {1,-4}
  """
  def mirror({r, c}), do: {r, -c}

  def transforms do
    for turns <- 0..3, mirror <- [true, false] do
      fn offset ->
        offset = Stream.iterate(offset, &Aoc.Grid.turn_left/1) |> Enum.at(turns)

        if mirror do
          mirror(offset)
        else
          offset
        end
      end
    end
  end

  def find_transform(coordinates, %{1 => p1, 2 => p2, 3 => p3}) do
    mine_12 = offset(coordinates[1], coordinates[2])
    mine_13 = offset(coordinates[1], coordinates[3])
    anchored_12 = offset(p1, p2)
    anchored_13 = offset(p1, p3)

    Enum.find(transforms(), fn t ->
      t.(mine_12) == anchored_12 and t.(mine_13) == anchored_13
    end)
  end

  def place(coordinates, anchors, transform, target) do
    target_offset = offset(coordinates[1], coordinates[target])
    transformed_offset = transform.(target_offset)
    Aoc.Grid.move(anchors[1], transformed_offset)
  end
end
