defmodule Mix.Tasks.Aoc.New do
  @shortdoc "Scaffolds a puzzle and fills its test from the page; re-run after each star"

  @moduledoc """
  Scaffolds a puzzle, and keeps its test up to date as you solve it.

      mix aoc.new                # today's puzzle (in December)
      mix aoc.new 2026 3
      mix aoc.new 2026 3 --notebook
      mix aoc.new 2026 3 --no-fetch
      mix aoc.new 2026 3 --lang ruby --lang go   # starters in other languages

  Creates `lib/aoc/yYYYY/dayDD.ex` and `test/aoc/yYYYY/dayDD_test.exs`, plus
  `notebooks/YYYY/dayDD.livemd` with `--notebook`. `--lang NAME` adds a starter
  in another language under `other/` (see `Aoc.Polyglot`). Existing files are left alone.

  Unless `--no-fetch` is given or the puzzle isn't out yet, it downloads the
  input and the puzzle page and fills in whatever placeholders the page now
  answers (see `Aoc.Examples`):

    * at the start: part 1's examples, each with its expected answer
    * after part 1's star: part 2's examples and answers, plus your part 1
      answer; an example part 2 shares with part 1 gets its test alongside
    * after part 2's star: your part 2 answer

  Each example gets its own `describe`. An answer the page doesn't make clear
  is left as `:expected` to fill in. So run it again after each star. Anything
  you've edited in the test is left alone. Finally it regenerates the README index.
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
        fill_test!(year, day)
      end
    end

    Mix.Task.run("aoc.readme", [])

    Mix.shell().info("""

    #{assigns[:url]}
      mix test #{Path.relative_to_cwd(Aoc.Puzzle.test_path(year, day))}
      mix aoc.solve #{year} #{day}
    """)
  end

  defp fill_test!(year, day) do
    test_path = Aoc.Puzzle.test_path(year, day)

    parts =
      try do
        # The input's shape tells example inputs from illustrations.
        year
        |> Aoc.Page.read!(day, refresh: true)
        |> Aoc.Page.parts(input: Aoc.Input.read!(year, day))
      rescue
        e in RuntimeError -> Mix.raise(e.message)
      end

    {contents, notes} = test_path |> File.read!() |> Aoc.Examples.fill(parts)
    File.write!(test_path, contents)
    # e.g. 11420235 -> 11_420_235, so a filled test is already formatted.
    Mix.Task.run("format", [test_path])

    Mix.shell().info([:green, "* filled ", :reset, Path.relative_to_cwd(test_path)])
    Enum.each(notes, &Mix.shell().info("    " <> &1))
  end

  defp generate(template, target, assigns) do
    if File.exists?(target) do
      Mix.shell().info([:yellow, "* exists ", :reset, Path.relative_to_cwd(target)])
    else
      copy_template(Path.join(@templates, template), target, assigns)
    end
  end
end
