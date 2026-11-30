defmodule Aoc.Polyglot do
  @moduledoc """
  Solutions in languages other than Elixir.

  Each one lives under `other/<language>/` and follows one contract: **read
  the puzzle input on stdin, print the part 1 answer on the first line and the
  part 2 answer on the second.** That's what lets `mix aoc.solve --all` run
  them side by side and compare.

  To add a language, add an entry to `languages/0` and a starter template at
  `priv/templates/other/<name>.eex`.
  """

  alias Aoc.Puzzle

  @root Puzzle.root()

  @doc """
  Supported languages. `path` is relative to the repo root; `run` returns the
  command for a solution file; `build` (optional) compiles it first and returns
  the path of what to run.
  """
  def languages do
    [
      %{name: "ruby", path: "other/ruby/:year/day:day.rb", run: &["ruby", &1]},
      %{name: "node", path: "other/node/:year/day:day.mjs", run: &["node", &1]},
      %{name: "go", path: "other/go/:year/day:day/main.go", build: &build_go/1, run: &[&1]}
    ]
  end

  def names, do: Enum.map(languages(), & &1.name)

  def language!(name) do
    Enum.find(languages(), &(&1.name == name)) ||
      Mix.raise("unknown language #{inspect(name)}; known: elixir, #{Enum.join(names(), ", ")}")
  end

  def path(%{path: pattern}, year, day) do
    pattern
    |> String.replace(":year", to_string(year))
    |> String.replace(":day", Puzzle.pad(day))
    |> then(&Path.join(@root, &1))
  end

  @doc "Languages that have a solution for this puzzle."
  def available(year, day), do: Enum.filter(languages(), &File.exists?(path(&1, year, day)))

  @doc """
  Runs one language's solution with `input_path` on stdin.

  Returns `{:ok, [part1, part2], microseconds}` or `{:error, message}`. The
  time covers the solution process only (including interpreter startup), not
  any build step.
  """
  def run(lang, year, day, input_path) do
    file = path(lang, year, day)

    with {:ok, target} <- build(lang, file) do
      command = lang.run.(target)

      {micros, {output, status}} =
        :timer.tc(fn ->
          System.cmd("sh", ["-c", ~s(exec "$@" < "$AOC_INPUT"), "sh" | command],
            env: [{"AOC_INPUT", input_path}],
            cd: Path.dirname(file)
          )
        end)

      case status do
        0 -> {:ok, output |> String.split("\n", trim: true) |> Enum.take(2), micros}
        _ -> {:error, "exited with status #{status}\n#{output}"}
      end
    end
  end

  defp build(%{build: build}, file), do: build.(file)
  defp build(_lang, file), do: {:ok, file}

  # Go solutions are one `package main` per day directory, sharing other/go/go.mod.
  defp build_go(file) do
    go_root = Path.join(@root, "other/go")
    package = "./" <> Path.relative_to(Path.dirname(file), go_root)
    bin = Path.join([@root, "_build/other/go", String.replace(package, "/", "_") <> ".bin"])
    File.mkdir_p!(Path.dirname(bin))

    case System.cmd("go", ["build", "-o", bin, package], cd: go_root, stderr_to_stdout: true) do
      {_, 0} -> {:ok, bin}
      {output, _} -> {:error, "go build failed\n#{output}"}
    end
  end
end
