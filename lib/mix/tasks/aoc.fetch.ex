defmodule Mix.Tasks.Aoc.Fetch do
  @shortdoc "Downloads and caches a puzzle input"

  @moduledoc """
  Downloads a puzzle input to `inputs/YYYY/DD.txt` if it isn't already cached.

      mix aoc.fetch            # today's puzzle (in December)
      mix aoc.fetch 2026 3

  See `Aoc.Input` for how the session cookie is found.
  """

  use Mix.Task

  @impl true
  def run(args) do
    {year, day} = Aoc.Puzzle.from_args(args)
    Application.ensure_all_started(:req)
    path = Aoc.Input.path(year, day)

    cond do
      File.exists?(path) ->
        Mix.shell().info([:yellow, "* cached ", :reset, Path.relative_to_cwd(path)])

      not Aoc.Input.unlocked?(year, day) ->
        Mix.shell().info([
          :yellow,
          "* not yet ",
          :reset,
          "#{year} day #{day} unlocks at #{Aoc.Input.unlocks_at(year, day)}; run `mix aoc.fetch #{year} #{day}` then"
        ])

      true ->
        try do
          Aoc.Input.fetch!(year, day)
        rescue
          e in RuntimeError -> Mix.raise(e.message)
        end

        Mix.shell().info([:green, "* fetched ", :reset, Path.relative_to_cwd(path)])
    end
  end
end
