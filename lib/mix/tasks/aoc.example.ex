defmodule Mix.Tasks.Aoc.Example do
  @shortdoc "Fills a puzzle's test with examples and answers from its page"

  @moduledoc """
  Downloads the puzzle page and fills the placeholders in the puzzle's test:
  the example, the example answers, and (once part 1 is solved) part 2.

      mix aoc.example              # today's puzzle (in December)
      mix aoc.example 2024 8

  `mix aoc.new` does this automatically; run it again after solving part 1 to
  pick up part 2. Edited tests are left alone. See `Aoc.Page` for how the
  example is found, and check what it fills in.
  """

  use Mix.Task

  @impl true
  def run(args) do
    {year, day} = Aoc.Puzzle.from_args(args)
    Application.ensure_all_started(:req)
    fill!(year, day, refresh: true)
  end

  @doc false
  def fill!(year, day, opts) do
    test_path = Aoc.Puzzle.test_path(year, day)

    unless File.exists?(test_path) do
      Mix.raise("no tests for #{year} day #{day} yet; try `mix aoc.new #{year} #{day}`")
    end

    parts =
      try do
        year |> Aoc.Page.read!(day, opts) |> Aoc.Page.parts()
      rescue
        e in RuntimeError -> Mix.raise(e.message)
      end

    {contents, notes} = test_path |> File.read!() |> Aoc.Examples.fill(parts)
    File.write!(test_path, contents)

    Mix.shell().info([:green, "* examples ", :reset, Path.relative_to_cwd(test_path)])
    Enum.each(notes, &Mix.shell().info("    " <> &1))
  end
end
