defmodule Aoc.Y2021.Day04 do
  @moduledoc """
  https://adventofcode.com/2021/day/4

  Bingo with a giant squid. Part 1 finds the first board to win, part 2 the
  last. The score is the winning number times the sum of unmarked numbers.
  """

  import Aoc.Parse

  defmodule Board do
    @moduledoc "A 5x5 bingo board: where each number is, and which squares are marked."

    empty_grid = Tuple.duplicate(false, 5) |> Tuple.duplicate(5)
    @enforce_keys [:coordinates]
    defstruct coordinates: %{}, grid: empty_grid

    def new(rows) do
      coordinates =
        for {line, row} <- Enum.with_index(rows),
            {number, column} <- Enum.with_index(line),
            into: %{},
            do: {number, {row, column}}

      %__MODULE__{coordinates: coordinates}
    end

    def mark(board, number) do
      case board.coordinates[number] do
        {row, column} -> put_in(board, access(row, column), true)
        nil -> board
      end
    end

    def unmarked_sum(board) do
      Enum.sum(
        for {number, {row, column}} <- board.coordinates,
            get_in(board, access(row, column)) == false,
            do: number
      )
    end

    def won?(board), do: row_won?(board) or column_won?(board)

    def row_won?(board) do
      board.grid
      |> Tuple.to_list()
      |> Enum.any?(&(&1 == {true, true, true, true, true}))
    end

    def column_won?(board) do
      Enum.any?(0..4, fn column ->
        Enum.all?(0..4, fn row -> get_in(board, access(row, column)) end)
      end)
    end

    defp access(row, column), do: [Access.key(:grid), Access.elem(row), Access.elem(column)]
  end

  def part1(input) do
    {numbers, boards} = parse(input)

    Enum.reduce_while(numbers, boards, fn number, boards ->
      boards = Enum.map(boards, &Board.mark(&1, number))

      if board = Enum.find(boards, &Board.won?/1) do
        {:halt, number * Board.unmarked_sum(board)}
      else
        {:cont, boards}
      end
    end)
  end

  def part2(input) do
    {numbers, boards} = parse(input)

    Enum.reduce_while(numbers, boards, fn number, boards ->
      boards = Enum.map(boards, &Board.mark(&1, number))

      case Enum.reject(boards, &Board.won?/1) do
        [] ->
          [board] = boards
          {:halt, number * Board.unmarked_sum(board)}

        boards ->
          {:cont, boards}
      end
    end)
  end

  defp parse(input) do
    [numbers | boards] = paragraphs(input)

    boards =
      Enum.map(boards, fn board ->
        board |> lines() |> Enum.map(&integers/1) |> Board.new()
      end)

    {integers(numbers), boards}
  end
end
