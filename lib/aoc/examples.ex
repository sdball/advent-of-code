defmodule Aoc.Examples do
  @moduledoc """
  Fills a puzzle's test file with examples and answers from its page (see
  `Aoc.Page`).

  Only untouched placeholders are replaced: an empty `@example`, `== :expected`
  in an example test, the `@tag :skip` on the part 2 test, and `== :answer` in
  a puzzle input test (with your accepted answer). Anything you've edited is
  left alone, so it's safe to run again after each star.
  """

  @doc """
  Returns `{contents, notes}`: the updated test file and a list of
  human-readable notes about what was filled in or skipped.
  """
  @answer_placeholder ~r/\.part[12]\(Aoc\.Input\.read!\(\d+, \d+\)\) == :answer$/m

  def fill(contents, parts) do
    {contents, notes} =
      Enum.reduce(parts, {contents, []}, fn part, {contents, notes} ->
        {contents, new_notes} = fill_part(contents, part, parts)
        {contents, notes ++ new_notes}
      end)

    notes =
      cond do
        length(parts) < 2 ->
          notes ++ ["part 2 isn't on the page yet; run `mix aoc.new` again after solving part 1"]

        contents =~ @answer_placeholder ->
          notes ++ ["run `mix aoc.new` again after each star to record your answers"]

        true ->
          notes
      end

    {contents, notes}
  end

  defp fill_part(contents, %{part: 1} = part, _parts) do
    {contents, example_note} = fill_example(contents, "example", part.example)
    {contents, answer_note} = fill_answer(contents, 1, "@example", part.answer)
    {contents, accepted_note} = fill_accepted(contents, 1, Map.get(part, :accepted))
    {contents, Enum.reject([example_note, answer_note, accepted_note], &is_nil/1)}
  end

  defp fill_part(contents, %{part: 2} = part, parts) do
    part1 = Enum.find(parts, &(&1.part == 1))

    own_example? =
      part.example != nil and not Map.has_key?(part, :example_from) and
        part.example != (part1 && part1.example)

    {contents, example_note, attr} =
      if own_example? and not String.contains?(contents, "@example_part2") do
        contents = add_part2_example(contents, part.example)
        {contents, "part 2 example: its own (@example_part2)", "@example_part2"}
      else
        {contents, nil,
         if(String.contains?(contents, "@example_part2"), do: "@example_part2", else: "@example")}
      end

    {contents, answer_note} = fill_answer(contents, 2, attr, part.answer)
    {contents, accepted_note} = fill_accepted(contents, 2, Map.get(part, :accepted))
    {contents, Enum.reject([example_note, answer_note, accepted_note], &is_nil/1)}
  end

  defp fill_part(contents, _part, _parts), do: {contents, []}

  # An empty `@example """ """` (with or without ~S) becomes the example.
  defp fill_example(contents, _name, nil),
    do: {contents, "no example found on the page; paste it in"}

  defp fill_example(contents, name, example) do
    placeholder = ~r/^  @#{name} (~S)?"""\n  """\n/m

    if Regex.match?(placeholder, contents) do
      {Regex.replace(placeholder, contents, fn _, _ -> heredoc(name, example) end, global: false),
       "part 1 example: #{line_count(example)} lines"}
    else
      {contents, nil}
    end
  end

  defp add_part2_example(contents, example) do
    # Insert after the @example heredoc's closing line.
    Regex.replace(
      ~r/^  @example (?:~S)?""".*?^  """\n/ms,
      contents,
      fn block -> block <> "\n" <> heredoc("example_part2", example) end,
      global: false
    )
  end

  defp fill_answer(contents, part, _attr, nil),
    do:
      {contents,
       if(placeholder?(contents, part), do: "part #{part} answer: not found; fill in :expected")}

  defp fill_answer(contents, part, attr, answer) do
    if placeholder?(contents, part) do
      contents =
        contents
        |> unskip(part)
        |> then(
          &Regex.replace(
            ~r/(\.part#{part}\()@example(?:_part2)?(\) == ):expected/,
            &1,
            fn _, call, eq -> call <> attr <> eq <> literal(answer) end,
            global: false
          )
        )

      {contents, "part #{part} answer: #{literal(answer)}"}
    else
      {contents, nil}
    end
  end

  # `== :answer` in the puzzle input test becomes the answer the site accepted.
  defp fill_accepted(contents, _part, nil), do: {contents, nil}

  defp fill_accepted(contents, part, accepted) do
    placeholder = ~r/(\.part#{part}\(Aoc\.Input\.read!\(\d+, \d+\)\) == ):answer$/m

    if Regex.match?(placeholder, contents) do
      {Regex.replace(placeholder, contents, fn _, call -> call <> literal(accepted) end,
         global: false
       ), "part #{part} puzzle answer: #{literal(accepted)}"}
    else
      {contents, nil}
    end
  end

  defp placeholder?(contents, part),
    do: contents =~ ~r/\.part#{part}\(@example(?:_part2)?\) == :expected/

  defp unskip(contents, part) do
    Regex.replace(
      ~r/  @tag :skip\n(  test "part #{part} example")/,
      contents,
      fn _, test -> test end,
      global: false
    )
  end

  @doc "A test-module heredoc attribute holding `example` verbatim."
  def heredoc(name, example) do
    body =
      example
      |> String.split("\n")
      |> Enum.drop(-1)
      |> Enum.map_join(fn
        "" -> "\n"
        line -> "  " <> line <> "\n"
      end)

    ~s(  @#{name} ~S"""\n) <> body <> ~s(  """\n)
  end

  @doc "Elixir source for an answer: integers bare, anything else as a string."
  def literal(answer) do
    if answer =~ ~r/^-?\d+$/, do: answer, else: inspect(answer)
  end

  defp line_count(example), do: example |> String.split("\n", trim: true) |> length()
end
