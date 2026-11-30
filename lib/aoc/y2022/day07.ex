defmodule Aoc.Y2022.Day07 do
  @moduledoc """
  https://adventofcode.com/2022/day/7

  No space left on device. Replay a terminal session of `cd` and `ls` to
  find every directory's total size (including subdirectories).
  """

  import Aoc.Parse

  @total_space 70_000_000
  @required_space 30_000_000

  def part1(input) do
    input
    |> directory_sizes()
    |> Map.values()
    |> Enum.filter(&(&1 <= 100_000))
    |> Enum.sum()
  end

  def part2(input) do
    sizes = directory_sizes(input)
    must_free = @required_space - (@total_space - sizes[["/"]])

    sizes
    |> Map.values()
    |> Enum.filter(&(&1 >= must_free))
    |> Enum.min()
  end

  @doc """
  Total size of each directory, keyed by its path as a list from the
  directory up to the root, e.g. `["e", "a", "/"]` for `/a/e`.
  """
  def directory_sizes(input) do
    {_cwd, sizes} =
      input
      |> lines()
      |> Enum.reduce({[], %{}}, fn
        "$ cd /", {_cwd, sizes} ->
          {["/"], sizes}

        "$ cd ..", {[_dir | parent], sizes} ->
          {parent, sizes}

        "$ cd " <> dir, {cwd, sizes} ->
          {[dir | cwd], sizes}

        line, {cwd, sizes} ->
          case Integer.parse(line) do
            {size, " " <> _name} -> {cwd, add_to_ancestors(sizes, cwd, size)}
            # `$ ls` and `dir x`
            :error -> {cwd, sizes}
          end
      end)

    sizes
  end

  defp add_to_ancestors(sizes, [], _size), do: sizes

  defp add_to_ancestors(sizes, [_dir | parent] = path, size) do
    sizes
    |> Map.update(path, size, &(&1 + size))
    |> add_to_ancestors(parent, size)
  end
end
