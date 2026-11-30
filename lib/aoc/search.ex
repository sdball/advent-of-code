defmodule Aoc.Search do
  @moduledoc """
  Graph searches over implicit graphs: you supply a start node and a function
  that returns a node's neighbors.
  """

  @doc """
  Breadth-first search. Returns `{:ok, steps, node}` for the first node
  satisfying `goal?`, or `:none`.

      iex> Aoc.Search.bfs(0, fn n -> [n + 1, n * 2] end, &(&1 == 10))
      {:ok, 5, 10}
  """
  def bfs(start, neighbors, goal?) do
    do_bfs(:queue.from_list([{start, 0}]), MapSet.new([start]), neighbors, goal?)
  end

  defp do_bfs(queue, seen, neighbors, goal?) do
    case :queue.out(queue) do
      {:empty, _} ->
        :none

      {{:value, {node, steps}}, queue} ->
        if goal?.(node) do
          {:ok, steps, node}
        else
          {queue, seen} =
            for n <- neighbors.(node), not MapSet.member?(seen, n), reduce: {queue, seen} do
              {q, s} -> {:queue.in({n, steps + 1}, q), MapSet.put(s, n)}
            end

          do_bfs(queue, seen, neighbors, goal?)
        end
    end
  end

  @doc """
  Distance in steps from `start` to every reachable node.

      iex> Aoc.Search.distances(0, fn n -> if n < 3, do: [n + 1], else: [] end)
      %{0 => 0, 1 => 1, 2 => 2, 3 => 3}
  """
  def distances(start, neighbors) do
    do_distances(:queue.from_list([start]), %{start => 0}, neighbors)
  end

  defp do_distances(queue, dist, neighbors) do
    case :queue.out(queue) do
      {:empty, _} ->
        dist

      {{:value, node}, queue} ->
        d = Map.fetch!(dist, node) + 1

        {queue, dist} =
          for n <- neighbors.(node), not Map.has_key?(dist, n), reduce: {queue, dist} do
            {q, acc} -> {:queue.in(n, q), Map.put(acc, n, d)}
          end

        do_distances(queue, dist, neighbors)
    end
  end

  @doc """
  Dijkstra's shortest path. `neighbors` returns `[{node, cost}]`.
  Returns `{:ok, cost, node}` for the cheapest node satisfying `goal?`, or `:none`.

      iex> edges = %{a: [b: 7, c: 2], c: [b: 1], b: [d: 1], d: []}
      iex> Aoc.Search.dijkstra(:a, &Map.fetch!(edges, &1), &(&1 == :d))
      {:ok, 4, :d}
  """
  def dijkstra(start, neighbors, goal?) do
    do_dijkstra(:gb_sets.singleton({0, start}), %{start => 0}, neighbors, goal?)
  end

  defp do_dijkstra(frontier, best, neighbors, goal?) do
    if :gb_sets.is_empty(frontier) do
      :none
    else
      {{cost, node}, frontier} = :gb_sets.take_smallest(frontier)

      cond do
        cost > Map.get(best, node, :infinity) ->
          do_dijkstra(frontier, best, neighbors, goal?)

        goal?.(node) ->
          {:ok, cost, node}

        true ->
          {frontier, best} =
            for {n, step} <- neighbors.(node),
                new_cost = cost + step,
                new_cost < Map.get(best, n, :infinity),
                reduce: {frontier, best} do
              {f, b} -> {:gb_sets.add({new_cost, n}, f), Map.put(b, n, new_cost)}
            end

          do_dijkstra(frontier, best, neighbors, goal?)
      end
    end
  end
end
