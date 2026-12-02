defmodule Aoc.Parse do
  @moduledoc """
  Small parsing helpers that come up in nearly every puzzle.

  `import Aoc.Parse` in a solution module to use them unqualified.
  """

  @doc """
  Non-empty lines.

      iex> Aoc.Parse.lines("a\\nb\\n")
      ["a", "b"]
  """
  def lines(input), do: String.split(input, ["\r\n", "\n"], trim: true)

  @doc """
  Blank-line separated blocks, each still a string.

      iex> Aoc.Parse.paragraphs("a\\nb\\n\\nc\\n")
      ["a\\nb", "c"]
  """
  def paragraphs(input) do
    input
    |> String.replace("\r\n", "\n")
    |> String.trim()
    |> String.split(~r/\n\s*\n/)
  end

  @doc """
  Every integer in a string, including negatives, ignoring everything else.

      iex> Aoc.Parse.integers("x=-3, y=14 -> 7")
      [-3, 14, 7]
  """
  def integers(string) do
    ~r/-?\d+/
    |> Regex.scan(string)
    |> Enum.map(fn [n] -> String.to_integer(n) end)
  end

  @doc """
  Like `integers/1` but for each line.

      iex> Aoc.Parse.integer_lines("1 2\\n3 4\\n")
      [[1, 2], [3, 4]]
  """
  def integer_lines(input), do: input |> lines() |> Enum.map(&integers/1)

  @doc """
  The digits of a string of digits, ignoring anything else.

      iex> Aoc.Parse.digits("1203\\n")
      [1, 2, 0, 3]
  """
  def digits(string) do
    for <<c <- string>>, c in ?0..?9, do: c - ?0
  end

  @doc """
  Split an input string into a list of characters.

      iex> Aoc.Parse.chars("abcde\\n")
      ["a", "b", "c", "d", "e"]
  """
  def chars(string), do: string |> String.trim() |> String.graphemes()
end
