defmodule Mix.Tasks.Aoc.Solve do
  @shortdoc "Runs a solution against the real input"

  @moduledoc """
  Runs a puzzle's solution against its input and prints answers with timings.

      mix aoc.solve                      # today's puzzle (in December)
      mix aoc.solve 2026 3
      mix aoc.solve 2026 3 --part 2

  Other languages (see `Aoc.Polyglot`):

      mix aoc.solve 2026 3 --lang ruby   # just Ruby (repeat --lang for more)
      mix aoc.solve 2026 3 --all         # Elixir and every other language, compared

  `--input PATH` runs against a different file, e.g. an example you saved.

  Against the real input, each answer is checked against the one the site
  accepted (from the cached puzzle page): `✓` if it matches, `✗` if not. It
  also reminds you when the test hasn't recorded your answers yet.
  """

  use Mix.Task

  alias Aoc.Polyglot

  @impl true
  def run(args) do
    {opts, args} =
      OptionParser.parse!(args,
        strict: [part: :integer, lang: :keep, all: :boolean, input: :string]
      )

    {year, day} = Aoc.Puzzle.from_args(args)
    Mix.Task.run("app.start")

    input_path = opts[:input] || fetch_input!(year, day)
    langs = Keyword.get_values(opts, :lang)

    cond do
      opts[:all] ->
        compare(year, day, input_path, [
          "elixir" | Enum.map(Polyglot.available(year, day), & &1.name)
        ])

      langs != [] ->
        compare(year, day, input_path, langs)

      true ->
        solve_elixir(year, day, input_path, opts[:part], is_nil(opts[:input]))
    end
  end

  defp fetch_input!(year, day) do
    Aoc.Input.fetch!(year, day)
  rescue
    e in RuntimeError -> Mix.raise(e.message)
  end

  defp solve_elixir(year, day, input_path, part, real_input?) do
    module = elixir_module!(year, day)
    input = File.read!(input_path)
    accepted = if real_input?, do: accepted_answers(year, day), else: []

    Mix.shell().info("#{year} day #{day}")

    for part <- if(part, do: [part], else: [1, 2]) do
      case run_part(module, part, input) do
        {:ok, answer, micros} ->
          check = check(answer, Enum.at(accepted, part - 1))
          Mix.shell().info("  part #{part}: #{show(answer)}  (#{format_time(micros)})#{check}")

        :unsolved ->
          Mix.shell().info("  part #{part}: not solved")
      end
    end

    if real_input? and unrecorded_answers?(year, day) do
      Mix.shell().info([
        "\n",
        :yellow,
        "Your answers aren't all recorded in the test yet. ",
        :reset,
        "After each star, run `mix aoc.new #{year} #{day}` to record it."
      ])
    end
  end

  # From the cached page: no request, so answers accepted since it was last
  # downloaded aren't known until `mix aoc.new` refreshes it.
  defp accepted_answers(year, day) do
    path = Aoc.Page.path(year, day)
    if File.exists?(path), do: path |> File.read!() |> Aoc.Page.accepted(), else: []
  end

  defp check(_answer, nil), do: ""

  defp check(answer, accepted) do
    answer = to_answer(answer)

    cond do
      # Letters drawn in dots can't be compared with the letters the site accepted.
      String.contains?(answer, "\n") -> ""
      answer == accepted -> "  ✓"
      true -> "  ✗ accepted answer was #{accepted}"
    end
  end

  defp unrecorded_answers?(year, day) do
    path = Aoc.Puzzle.test_path(year, day)
    File.exists?(path) and File.read!(path) =~ ~r/Aoc\.Input\.read!\(.*\) == :answer$/m
  end

  defp compare(year, day, input_path, names) do
    Mix.shell().info("#{year} day #{day}\n")

    rows =
      for name <- Enum.uniq(names) do
        case name do
          "elixir" -> {name, run_elixir(year, day, input_path)}
          other -> {name, Polyglot.run(Polyglot.language!(other), year, day, input_path)}
        end
      end

    reference =
      Enum.find_value(rows, fn
        {_name, {:ok, answers, _}} -> answers
        _ -> nil
      end)

    widths = column_widths(rows)
    Mix.shell().info(format_row(["", "part 1", "part 2", "time"], widths))

    for {name, result} <- rows do
      case result do
        {:ok, answers, micros} ->
          [p1, p2] = mark(answers, reference)
          Mix.shell().info(format_row([name, p1, p2, format_time(micros)], widths))

        {:error, message} ->
          Mix.shell().error(format_row([name, "error", "", ""], widths))
          Mix.shell().error(indent(message))
      end
    end

    if Enum.any?(rows, fn {_, r} -> match?({:ok, a, _} when a != reference, r) end) do
      Mix.shell().info("\n✗ disagrees with #{elem(hd(rows), 0)}")
    end
  end

  defp run_elixir(year, day, input_path) do
    module = Aoc.Puzzle.module(year, day)

    if Code.ensure_loaded?(module) do
      input = File.read!(input_path)

      {micros, answers} =
        :timer.tc(fn ->
          for part <- [1, 2] do
            case run_part(module, part, input) do
              {:ok, answer, _} -> to_answer(answer)
              :unsolved -> "-"
            end
          end
        end)

      {:ok, answers, micros}
    else
      {:error, "no Elixir solution (#{inspect(module)})"}
    end
  end

  defp run_part(module, part, input) do
    fun = :"part#{part}"

    if function_exported?(module, fun, 1) do
      {micros, answer} = :timer.tc(module, fun, [input])
      {:ok, answer, micros}
    else
      :unsolved
    end
  end

  defp elixir_module!(year, day) do
    module = Aoc.Puzzle.module(year, day)

    unless Code.ensure_loaded?(module) do
      Mix.raise("#{inspect(module)} doesn't exist yet; try `mix aoc.new #{year} #{day}`")
    end

    module
  end

  defp to_answer(answer) when is_binary(answer) or is_integer(answer), do: to_string(answer)
  defp to_answer(answer), do: inspect(answer)

  # Multi-line answers (letters drawn in dots) print as a picture below the label.
  defp show(answer) when is_binary(answer) do
    if String.contains?(answer, "\n"),
      do: "\n" <> String.replace("    " <> answer, "\n", "\n    ") <> "\n ",
      else: inspect(answer)
  end

  defp show(answer), do: inspect(answer)

  defp mark(answers, reference) do
    answers = answers ++ List.duplicate("-", 2 - length(answers))

    answers
    |> Enum.zip(reference || answers)
    |> Enum.map(fn
      {same, same} -> same
      {answer, _} -> answer <> " ✗"
    end)
  end

  defp column_widths(rows) do
    cells =
      for {name, result} <- rows do
        case result do
          {:ok, [_ | _] = answers, _} -> [name | answers]
          _ -> [name]
        end
      end

    for i <- 0..2 do
      cells
      |> Enum.map(&String.length(Enum.at(&1, i, "")))
      |> Enum.max(fn -> 0 end)
      |> max(6)
      |> Kernel.+(2)
    end ++ [0]
  end

  defp format_row(cells, widths) do
    cells
    |> Enum.zip(widths)
    |> Enum.map_join(fn {cell, width} -> String.pad_trailing(cell, width) end)
    |> then(&("  " <> String.trim_trailing(&1)))
  end

  defp indent(text), do: text |> String.trim_trailing() |> String.replace(~r/^/m, "    ")

  defp format_time(micros) when micros < 1_000, do: "#{micros}µs"
  defp format_time(micros) when micros < 1_000_000, do: "#{Float.round(micros / 1_000, 1)}ms"
  defp format_time(micros), do: "#{Float.round(micros / 1_000_000, 2)}s"
end
