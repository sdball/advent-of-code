defmodule Mix.Tasks.Aoc.Readme do
  @shortdoc "Regenerates the solution index in README.md"

  @moduledoc """
  Rewrites the section of README.md between the `aoc:index` markers with a
  table per year linking each day's solution module and notebook.
  """

  use Mix.Task

  @start "<!-- aoc:index:start -->"
  @stop "<!-- aoc:index:stop -->"

  @impl true
  def run(_args) do
    root = Aoc.Puzzle.root()
    readme = Path.join(root, "README.md")

    solutions = index_files(root, "lib/aoc/y*/day*.ex", ~r|y(\d{4})/day(\d{2})\.ex$|)
    notebooks = index_files(root, "notebooks/*/day*.livemd", ~r|(\d{4})/day(\d{2})\.livemd$|)

    others =
      for lang <- Aoc.Polyglot.languages(),
          {key, path} <- index_files(root, glob(lang.path), regex(lang.path)),
          reduce: %{} do
        acc -> Map.update(acc, key, [{lang.name, path}], &(&1 ++ [{lang.name, path}]))
      end

    index =
      (Map.keys(solutions) ++ Map.keys(notebooks) ++ Map.keys(others))
      |> Enum.uniq()
      |> Enum.group_by(fn {y, _} -> y end, fn {_, d} -> d end)
      |> Enum.sort_by(fn {y, _} -> -y end)
      |> Enum.map_join("\n", fn {year, days} ->
        rows =
          days
          |> Enum.sort()
          |> Enum.map_join("\n", fn day ->
            key = {year, day}

            "| [#{day}](#{Aoc.Puzzle.url(year, day)}) | #{link(solutions[key])} | #{link(notebooks[key])} | #{other_links(others[key])} |"
          end)

        """
        ### #{year}

        | Day | Solution | Notebook | Other |
        |----:|----------|----------|-------|
        #{rows}
        """
      end)

    contents = File.read!(readme)

    unless String.contains?(contents, @start) and String.contains?(contents, @stop) do
      Mix.raise("README.md needs #{@start} and #{@stop} markers")
    end

    [before, rest] = String.split(contents, @start, parts: 2)
    [_old, after_index] = String.split(rest, @stop, parts: 2)

    File.write!(readme, before <> @start <> "\n\n" <> index <> "\n" <> @stop <> after_index)
    Mix.shell().info([:green, "* updated ", :reset, "README.md"])
  end

  defp index_files(root, glob, regex) do
    for path <- Path.wildcard(Path.join(root, glob)),
        [_, y, d] <- [Regex.run(regex, path)],
        into: %{},
        do: {{String.to_integer(y), String.to_integer(d)}, Path.relative_to(path, root)}
  end

  defp other_links(nil), do: ""

  defp other_links(links),
    do: Enum.map_join(links, ", ", fn {name, path} -> "[#{name}](#{path})" end)

  # "other/go/:year/day:day/main.go" -> glob and capture regex
  defp glob(pattern), do: pattern |> String.replace(":year", "*") |> String.replace(":day", "*")

  defp regex(pattern) do
    pattern
    |> Regex.escape()
    |> String.replace(":year", "(\\d{4})")
    |> String.replace(":day", "(\\d{2})")
    |> then(&Regex.compile!(&1 <> "$"))
  end

  defp link(nil), do: ""
  defp link(path), do: "[#{Path.basename(path)}](#{path})"
end
