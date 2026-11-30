defmodule Aoc.Y2016.Day01 do
  @moduledoc """
  https://adventofcode.com/2016/day/1

  Two approaches from 2016, kept together:

    * part 1 transforms a position through a list of instructions
    * part 2 walks a `Aoc.Y2016.Day01.Citywalk` GenServer one block at a time
      and looks for the first point visited twice
  """

  alias Aoc.Y2016.Day01.Citywalk

  def part1(input), do: follow(input)

  def part2(input) do
    {:ok, pid} = Citywalk.start_link()
    :ok = Citywalk.follow(pid, list_of(input))

    case Citywalk.find_first_revisit(pid) do
      :none -> :none
      point -> Citywalk.distance_from_start(point)
    end
  end

  def follow(""), do: 0
  def follow(instructions), do: follow(starting_position(), list_of(instructions))

  def follow(position, []), do: abs(position.x) + abs(position.y)
  def follow(position, [:left | remaining]), do: position |> turn_left() |> follow(remaining)
  def follow(position, [:right | remaining]), do: position |> turn_right() |> follow(remaining)
  def follow(position, [blocks | remaining]), do: position |> walk(blocks) |> follow(remaining)

  def turn_left(position) do
    new_direction =
      case position.direction do
        :north -> :west
        :west -> :south
        :south -> :east
        :east -> :north
      end

    %{position | direction: new_direction}
  end

  def turn_right(position) do
    new_direction =
      case position.direction do
        :north -> :east
        :east -> :south
        :south -> :west
        :west -> :north
      end

    %{position | direction: new_direction}
  end

  def walk(position, blocks) do
    case position.direction do
      :north -> %{position | y: position.y + blocks}
      :east -> %{position | x: position.x + blocks}
      :south -> %{position | y: position.y - blocks}
      :west -> %{position | x: position.x - blocks}
    end
  end

  def list_of(""), do: []

  def list_of(instructions) do
    instructions
    |> String.split(~r{[^0-9LR]}, trim: true)
    |> Enum.flat_map(&parse/1)
  end

  defp parse("L" <> number), do: [:left, String.to_integer(number)]
  defp parse("R" <> number), do: [:right, String.to_integer(number)]

  def starting_position, do: %{direction: :north, x: 0, y: 0}
end
