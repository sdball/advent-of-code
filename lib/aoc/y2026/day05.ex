defmodule Aoc.Y2026.Day05 do
  @moduledoc """
  https://adventofcode.com/2026/day/5
  """

  def part1(input) do
    input
    |> parse()
    |> all_values_reachable(3)
    |> Enum.sum()
  end

  def part2(input) do
    input
    |> parse()
    |> all_values_reachable()
    |> Enum.sum()
  end

  def parse(input) do
    input
    |> String.trim()
    |> String.replace(" ", "")
    |> String.split(~r/[\[\]]/, trim: true)
    |> Enum.map(&button/1)
  end

  @doc """
  Convert a button string into an operation.

    iex> Aoc.Y2026.Day05.button("/3")
    {:divide, 3}

    iex> Aoc.Y2026.Day05.button("*9")
    {:multiply, 9}

    iex> Aoc.Y2026.Day05.button("1->9")
    {:replace, 1, 9}

    iex> Aoc.Y2026.Day05.button("*6")
    {:multiply, 6}

    iex> Aoc.Y2026.Day05.button("bksp")
    :backspace

    iex> Aoc.Y2026.Day05.button("oct")
    :octal

    iex> Aoc.Y2026.Day05.button("3")
    3

    iex> Aoc.Y2026.Day05.button("0->9")
    {:replace, 0, 9}

    iex> Aoc.Y2026.Day05.button("9")
    9
  """
  def button("/" <> value), do: {:divide, String.to_integer(value)}
  def button("*" <> value), do: {:multiply, String.to_integer(value)}
  def button("bksp"), do: :backspace
  def button("oct"), do: :octal
  def button(<<a::binary-size(1)>>), do: String.to_integer(a)

  def button(<<a::binary-size(1), "->", b::binary-size(1)>>) do
    {:replace, String.to_integer(a), String.to_integer(b)}
  end

  @doc """
  Apply a button press to a value.

    iex> Aoc.Y2026.Day05.press(0, button("3"))
    3

    iex> Aoc.Y2026.Day05.press(3, button("3"))
    33

    iex> Aoc.Y2026.Day05.press(0, button("*11"))
    0

    iex> Aoc.Y2026.Day05.press(123, button("*11"))
    1353

    iex> Aoc.Y2026.Day05.press(118, button("/7"))
    16

    iex> Aoc.Y2026.Day05.press(16, button("/7"))
    2

    iex> Aoc.Y2026.Day05.press(101, button("1->8"))
    808

    iex> Aoc.Y2026.Day05.press(0, button("0->8"))
    8

    iex> Aoc.Y2026.Day05.press(123, button("oct"))
    173

    iex> Aoc.Y2026.Day05.press(173, button("oct"))
    255

    iex> Aoc.Y2026.Day05.press(26, button("bksp"))
    2

    iex> Aoc.Y2026.Day05.press(2, button("bksp"))
    0

    iex> Aoc.Y2026.Day05.press(0, button("bksp"))
    0

    iex> Aoc.Y2026.Day05.press(4096, button("*2"))
    8192

    iex> Aoc.Y2026.Day05.press(8192, button("*2"))
    8192
  """
  def press(current, operation) do
    case handle_press(current, operation) do
      n when n > 9999 -> current
      n -> n
    end
  end

  defp handle_press(current, {:multiply, value}), do: current * value
  defp handle_press(current, {:divide, value}), do: div(current, value)

  defp handle_press(current, value) when is_integer(value) do
    (Integer.to_string(current) <> Integer.to_string(value))
    |> String.to_integer()
  end

  defp handle_press(current, {:replace, a, b}) do
    Integer.to_string(current)
    |> String.replace(Integer.to_string(a), Integer.to_string(b))
    |> String.to_integer()
  end

  defp handle_press(current, :octal) do
    Integer.to_string(current, 8) |> String.to_integer()
  end

  defp handle_press(current, :backspace), do: div(current, 10)

  defp press_all_the_buttons(values, buttons) do
    for button <- buttons, value <- values, into: values do
      press(value, button)
    end
  end

  defp all_values_reachable(buttons, step_limit \\ :infinity) do
    Stream.iterate(1, &(&1 + 1))
    |> Enum.reduce_while(MapSet.new([0]), fn step, acc ->
      new_acc =
        press_all_the_buttons(acc, buttons)

      cond do
        step >= step_limit ->
          {:halt, new_acc}

        MapSet.size(new_acc) == MapSet.size(acc) ->
          {:halt, new_acc}

        true ->
          {:cont, new_acc}
      end
    end)
  end
end
