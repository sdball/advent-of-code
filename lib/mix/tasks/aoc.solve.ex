defmodule Mix.Tasks.Aoc.Solve do
  @shortdoc "Runs a solution against the real input"

  @moduledoc """
  Runs `part1/1` and `part2/1` against the puzzle input and prints answers with timings.

      mix aoc.solve              # today's puzzle (in December)
      mix aoc.solve 2026 3
      mix aoc.solve 2026 3 --part 2
  """

  use Mix.Task

  @impl true
  def run(args) do
    {opts, args} = OptionParser.parse!(args, strict: [part: :integer])
    {year, day} = Aoc.Puzzle.from_args(args)

    Mix.Task.run("app.start")
    module = Aoc.Puzzle.module(year, day)

    unless Code.ensure_loaded?(module) do
      Mix.raise("#{inspect(module)} doesn't exist yet; try `mix aoc.new #{year} #{day}`")
    end

    input = Aoc.Input.read!(year, day)
    parts = if opts[:part], do: [opts[:part]], else: [1, 2]

    Mix.shell().info("#{year} day #{day}")

    for part <- parts do
      fun = :"part#{part}"

      if function_exported?(module, fun, 1) do
        {micros, answer} = :timer.tc(module, fun, [input])
        Mix.shell().info("  part #{part}: #{inspect(answer)}  (#{format_time(micros)})")
      else
        Mix.shell().info("  part #{part}: not solved")
      end
    end
  end

  defp format_time(micros) when micros < 1_000, do: "#{micros}µs"
  defp format_time(micros) when micros < 1_000_000, do: "#{Float.round(micros / 1_000, 1)}ms"
  defp format_time(micros), do: "#{Float.round(micros / 1_000_000, 2)}s"
end
