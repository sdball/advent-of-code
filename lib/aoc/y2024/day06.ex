defmodule Aoc.Y2024.Day06 do
  @moduledoc """
  https://adventofcode.com/2024/day/6

  Guard Gallivant. The guard walks forward, turning right at each obstacle,
  until leaving the map. Part 1 counts the positions visited. Part 2 counts
  the single obstacles that would trap the guard in a loop.

  Part 2 tries an obstacle at each position on the guard's original path
  (anywhere else, the guard never meets it). Three things keep that cheap:

    * The guard's walk is identical up to the moment it first reaches the new
      obstacle, so each trial starts right there instead of from the start.
    * A loop always includes a turn, and the guard is looping exactly when it
      repeats a turn. So only turns are remembered, not every step.
    * Trials run in parallel over chunks of candidates, so the map is copied
      to each worker process once rather than once per candidate.
  """

  alias Aoc.Grid

  def part1(input) do
    {map, start} = parse(input)

    map
    |> path(start)
    |> MapSet.new(fn {position, _facing} -> position end)
    |> MapSet.size()
  end

  def part2(input) do
    {map, start} = parse(input)
    candidates = map |> path(start) |> first_arrivals()
    chunk_size = div(length(candidates), System.schedulers_online()) + 1

    candidates
    |> Enum.chunk_every(chunk_size)
    |> Task.async_stream(fn chunk ->
      Enum.count(chunk, fn {obstacle, {position, facing}} ->
        loops?(Map.put(map, obstacle, "#"), position, facing)
      end)
    end)
    |> Enum.reduce(0, fn {:ok, count}, total -> total + count end)
  end

  @doc "Every `{position, facing}` on the guard's way out, in order (turns included)."
  def path(map, start), do: path(map, start, Grid.north(), [])

  defp path(map, position, facing, states) do
    states = [{position, facing} | states]
    ahead = Grid.move(position, facing)

    case map do
      %{^ahead => "#"} -> path(map, position, Grid.turn_right(facing), states)
      %{^ahead => _} -> path(map, ahead, facing, states)
      %{} -> Enum.reverse(states)
    end
  end

  @doc """
  Each position on the path (except the start), paired with the guard's
  `{position, facing}` just before it first steps there.
  """
  def first_arrivals([{start, _facing} | _] = path) do
    {_seen, arrivals} =
      for [before, {position, _facing}] <- Enum.chunk_every(path, 2, 1, :discard),
          reduce: {MapSet.new([start]), []} do
        {seen, arrivals} ->
          if position in seen,
            do: {seen, arrivals},
            else: {MapSet.put(seen, position), [{position, before} | arrivals]}
      end

    arrivals
  end

  @doc "Whether the guard, from `position` facing `facing`, walks in a loop."
  def loops?(map, position, facing, turns \\ MapSet.new()) do
    ahead = Grid.move(position, facing)

    case map do
      %{^ahead => "#"} ->
        turn = {position, facing}

        if turn in turns,
          do: true,
          else: loops?(map, position, Grid.turn_right(facing), MapSet.put(turns, turn))

      %{^ahead => _} ->
        loops?(map, ahead, facing, turns)

      %{} ->
        false
    end
  end

  defp parse(input) do
    map = Grid.parse(input)
    {map, Grid.find(map, "^")}
  end
end
