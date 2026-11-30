defmodule Mix.Tasks.Aoc.Test do
  @shortdoc "Runs the tests for one puzzle"

  @moduledoc """
  Runs one puzzle's test file without typing its path.

      mix aoc.test                         # today's puzzle (in December)
      mix aoc.test 2024 8
      mix aoc.test 2024 8 --include input  # any other args go to `mix test`

  To rerun on every save, see `bin/watch`.
  """

  use Mix.Task

  @impl true
  def run(args) do
    {puzzle_args, test_args} = split_puzzle_args(args)
    {year, day} = Aoc.Puzzle.from_args(puzzle_args)
    path = Aoc.Puzzle.test_path(year, day)

    unless File.exists?(path) do
      Mix.raise("no tests for #{year} day #{day} yet; try `mix aoc.new #{year} #{day}`")
    end

    Mix.Task.run("test", [Path.relative_to_cwd(path) | test_args])
  end

  # Leading `YEAR DAY` integers select the puzzle; everything else is for `mix test`.
  defp split_puzzle_args([year, day | rest]) do
    if integer?(year) and integer?(day), do: {[year, day], rest}, else: {[], [year, day | rest]}
  end

  defp split_puzzle_args(args), do: {[], args}

  defp integer?(string), do: match?({_, ""}, Integer.parse(string))
end
