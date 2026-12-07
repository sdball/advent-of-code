defmodule Aoc.SearchTest do
  use ExUnit.Case, async: true
  doctest Aoc.Search

  test "bfs and dijkstra across a grid maze" do
    grid = Aoc.Grid.parse("S.#\n#..\n#.E\n")
    start = Aoc.Grid.find(grid, "S")
    goal = Aoc.Grid.find(grid, "E")
    open = fn pos -> for {n, v} <- Aoc.Grid.neighbors_in(grid, pos), v != "#", do: n end

    assert {:ok, 4, ^goal} = Aoc.Search.bfs(start, open, &(&1 == goal))

    assert {:ok, 4, ^goal} =
             Aoc.Search.dijkstra(start, &Enum.map(open.(&1), fn n -> {n, 1} end), &(&1 == goal))

    assert Aoc.Search.bfs(start, open, &(&1 == {9, 9})) == :none
  end

  test "distances when nodes at the same distance are connected" do
    triangle = %{a: [:b, :c], b: [:a, :c], c: [:a, :b]}

    assert Aoc.Search.distances(:a, &Map.fetch!(triangle, &1)) == %{a: 0, b: 1, c: 1}
  end
end
