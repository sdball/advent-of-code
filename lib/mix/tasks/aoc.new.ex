defmodule Mix.Tasks.Aoc.New do
  @shortdoc "Scaffolds a solution, test, and (optionally) notebook; fetches input"

  @moduledoc """
  Scaffolds a puzzle.

      mix aoc.new                # today's puzzle (in December)
      mix aoc.new 2026 3
      mix aoc.new 2026 3 --notebook
      mix aoc.new 2026 3 --no-fetch
      mix aoc.new 2026 3 --lang ruby --lang go   # starters in other languages

  Creates `lib/aoc/yYYYY/dayDD.ex` and `test/aoc/yYYYY/dayDD_test.exs`, plus
  `notebooks/YYYY/dayDD.livemd` with `--notebook`. `--lang NAME` adds a starter
  in another language under `other/` (see `Aoc.Polyglot`). Existing files are left alone.
  Unless `--no-fetch` is given or the puzzle isn't out yet, downloads the input
  and fills the test with the example and its answer (see `mix aoc.example`).
  Then regenerates the README index.
  """

  use Mix.Task

  import Mix.Generator

  @templates Path.expand("../../../priv/templates", __DIR__)

  @impl true
  def run(args) do
    {opts, args} =
      OptionParser.parse!(args, strict: [notebook: :boolean, fetch: :boolean, lang: :keep])

    {year, day} = Aoc.Puzzle.from_args(args)

    assigns = [
      year: year,
      day: day,
      pad: Aoc.Puzzle.pad(day),
      module: inspect(Aoc.Puzzle.module(year, day)),
      url: Aoc.Puzzle.url(year, day)
    ]

    generate("solution.ex.eex", Aoc.Puzzle.solution_path(year, day), assigns)
    generate("test.exs.eex", Aoc.Puzzle.test_path(year, day), assigns)

    if opts[:notebook] do
      generate("notebook.livemd.eex", Aoc.Puzzle.notebook_path(year, day), assigns)
    end

    for name <- Keyword.get_values(opts, :lang) do
      lang = Aoc.Polyglot.language!(name)
      generate("other/#{lang.name}.eex", Aoc.Polyglot.path(lang, year, day), assigns)
    end

    if Keyword.get(opts, :fetch, true) do
      Mix.Task.run("aoc.fetch", [to_string(year), to_string(day)])

      if Aoc.Input.unlocked?(year, day) do
        Mix.Tasks.Aoc.Example.fill!(year, day, refresh: true)
      end
    end

    Mix.Task.run("aoc.readme", [])

    Mix.shell().info("""

    #{assigns[:url]}
      mix test #{Path.relative_to_cwd(Aoc.Puzzle.test_path(year, day))}
      mix aoc.solve #{year} #{day}
    """)
  end

  defp generate(template, target, assigns) do
    if File.exists?(target) do
      Mix.shell().info([:yellow, "* exists ", :reset, Path.relative_to_cwd(target)])
    else
      copy_template(Path.join(@templates, template), target, assigns)
    end
  end
end
