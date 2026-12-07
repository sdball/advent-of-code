defmodule Aoc.Examples do
  @moduledoc """
  Fills a puzzle's test file with examples and answers from its page (see
  `Aoc.Page`).

  Each example gets its own `describe "example N"` with an `@input` and the
  tests that use it. An example is placed by its input: if a describe already
  holds that input, the part's test goes in it (filling in a `== :expected`
  placeholder test, or added alongside the other part's); otherwise a new
  describe is added after the last example. So when part 2 reuses some of part
  1's examples, its tests sit next to part 1's.

  An answer the page doesn't make clear stays `:expected`, for you to fill in.
  `== :answer` in a puzzle input test becomes your accepted answer. Anything
  you've edited is left alone, so it's safe to run again after each star.
  """

  @answer_placeholder ~r/\.part[12]\(Aoc\.Input\.read!\(\d+, \d+\)\) == :answer$/m

  @part2_placeholder ~r/\n    @tag :skip\n    test "part 2" do\n      assert \w+\.part2\(@input\) == :expected\n    end\n/
  @before_puzzle_input ~r/^(?:  #.*\n)*  describe "puzzle input"/m
  @example_describe ~r/^  describe "example (\d+)" do\n.*?^  end\n/ms
  @input_attr ~r/^    @input (~S"""\n.*?^    """|"(?:[^"\\]|\\.)*")/ms
  @any_input_attr ~r/^ *@input (~S"""\n.*?^ *"""|"(?:[^"\\]|\\.)*")/ms

  @doc """
  Returns `{contents, notes}`: the updated test file and a list of
  human-readable notes about what was filled in or skipped.
  """
  def fill(contents, parts) do
    {contents, notes} =
      Enum.reduce(parts, {contents, []}, fn part, {contents, notes} ->
        {contents, new_notes} = fill_part(contents, part)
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

  defp fill_part(contents, %{part: part} = info) when part in [1, 2] do
    {contents, example_notes} = fill_examples(contents, part, info.examples)
    {contents, accepted_note} = fill_accepted(contents, part, Map.get(info, :accepted))
    {contents, example_notes ++ List.wrap(accepted_note)}
  end

  defp fill_part(contents, _part), do: {contents, []}

  defp fill_examples(contents, part, []) do
    if part == 1 and untouched_example_1?(contents),
      do: {contents, ["no example found on the page; paste it in"]},
      else: {contents, []}
  end

  defp fill_examples(contents, part, examples) do
    contents = if part == 1, do: start_example_1(contents, hd(examples).input), else: contents

    {placed, contents} = Enum.map_reduce(examples, contents, &place(&2, part, &1))

    # Part 2's examples are placed by their inputs, so the skipped part 2
    # placeholder test in example 1 isn't needed (unless example 1 got one).
    contents =
      if part == 2,
        do: String.replace(contents, @part2_placeholder, "", global: false),
        else: contents

    {contents, notes(part, examples, placed)}
  end

  defp notes(part, examples, placed) do
    added = Enum.count(placed, &(&1 != :kept))

    if added == 0 do
      []
    else
      blanks = Enum.count(examples, &is_nil(&1.answer))
      alongside = Enum.count(placed, &(&1 in [:alongside, :filled]))

      where =
        if part == 2 and alongside > 0,
          do: " (#{alongside} alongside part 1's, #{added - alongside} new)",
          else: ""

      ["part #{part}: #{added} example#{if added == 1, do: "", else: "s"}#{where}"] ++
        if blanks > 0,
          do: [
            "part #{part}: #{blanks} answer#{if blanks == 1, do: "", else: "s"} not clear from the page; fill in :expected"
          ],
          else: []
    end
  end

  defp untouched_example_1?(contents) do
    Enum.any?(describes(contents), fn {name, _block, input} -> name == "1" and input == "" end)
  end

  # The template's example 1 has an empty @input: give it the first example.
  defp start_example_1(contents, input) do
    case Enum.find(describes(contents), fn {name, _, input} -> name == "1" and input == "" end) do
      {_, block, _} ->
        String.replace(
          contents,
          block,
          Regex.replace(
            @input_attr,
            block,
            fn _, _ -> String.trim_trailing(input_source(input)) end,
            global: false
          ),
          global: false
        )

      nil ->
        contents
    end
  end

  # `{outcome, contents}`: :filled a placeholder test, :alongside another
  # part's test, :new describe, or :kept what was already there.
  defp place(contents, part, example) do
    test = test_source(module(contents), part, example.answer)
    key = String.trim_trailing(example.input)

    case Enum.find(describes(contents), fn {_, _, input} ->
           is_binary(input) and String.trim_trailing(input) == key
         end) do
      {_name, block, _input} ->
        existing =
          ~r/(?:    @tag :skip\n)?    test "part #{part}" do\n      assert \w+\.part#{part}\(@input\) == (.*)\n    end\n/

        case Regex.run(existing, block) do
          [whole, ":expected"] ->
            {:filled,
             String.replace(contents, block, String.replace(block, whole, test), global: false)}

          [_whole, _answer] ->
            {:kept, contents}

          nil ->
            with_test = String.replace_suffix(block, "  end\n", "\n" <> test <> "  end\n")
            {:alongside, String.replace(contents, block, with_test, global: false)}
        end

      nil ->
        describe =
          ~s(  describe "example #{next_example_number(contents)}" do\n) <>
            input_source(example.input) <> "\n" <> test <> "  end\n\n"

        {:new,
         Regex.replace(@before_puzzle_input, contents, fn rest -> describe <> rest end,
           global: false
         )}
    end
  end

  # Every `describe "example N"` as `{"N", block, input}`. A test reads the
  # last `@input` set above it, in its describe or before it (say at the top
  # of the module, shared with other tests), so that's the describe's input;
  # nil if none is set.
  defp describes(contents) do
    inputs =
      for [{at, _}, {start, length}] <- Regex.scan(@any_input_attr, contents, return: :index) do
        {at, contents |> binary_part(start, length) |> Code.eval_string() |> elem(0)}
      end

    for [{start, length}, {name_start, name_length}] <-
          Regex.scan(@example_describe, contents, return: :index) do
      input =
        inputs
        |> Enum.take_while(fn {at, _} -> at < start + length end)
        |> List.last({nil, nil})
        |> elem(1)

      {binary_part(contents, name_start, name_length), binary_part(contents, start, length),
       input}
    end
  end

  defp module(contents) do
    case Regex.run(~r/assert (\w+)\.part[12]\(/, contents, capture: :all_but_first) do
      [module] -> module
      nil -> "Solution"
    end
  end

  defp test_source(module, part, answer) do
    """
        test "part #{part}" do
          assert #{module}.part#{part}(@input) == #{if answer, do: literal(answer), else: ":expected"}
        end
    """
  end

  # A block of lines as a heredoc; an inline one-liner (no newline) as a string.
  defp input_source(input) do
    if String.contains?(input, "\n"),
      do: heredoc("input", input),
      else: "    @input #{inspect(input)}\n"
  end

  defp next_example_number(contents) do
    ~r/^  describe "example (\d+)"/m
    |> Regex.scan(contents, capture: :all_but_first)
    |> Enum.map(fn [n] -> String.to_integer(n) end)
    |> Enum.max(fn -> 0 end)
    |> Kernel.+(1)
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

  @doc "A heredoc attribute, indented to sit inside a `describe`, holding `example` verbatim."
  def heredoc(name, example) do
    body =
      example
      |> String.split("\n")
      |> Enum.drop(-1)
      |> Enum.map_join(fn
        "" -> "\n"
        line -> "    " <> line <> "\n"
      end)

    ~s(    @#{name} ~S"""\n) <> body <> ~s(    """\n)
  end

  @doc "Elixir source for an answer: integers bare, anything else as a string."
  def literal(answer) do
    if answer =~ ~r/^-?\d+$/, do: answer, else: inspect(answer)
  end
end
