defmodule Aoc.Page do
  @moduledoc """
  Puzzle description pages, used to pre-fill tests with each part's example.

  Pages are cached at `inputs/YYYY/DD.html` (gitignored with the inputs, so
  puzzle text is never committed). Part 2 only appears on the page after you
  solve part 1, and your answers only after you solve each part, so
  `refresh: true` re-downloads it.

  Extracting examples is a heuristic (see `parts/1`) that fits most days:

    * an example is a `<pre><code>` block introduced by text that mentions
      "example", skipping illustrations, diagrams, and blocks that refer back
      to "the example above"; or a list item introduced as an example that
      holds its input and answer inline
    * its answer is the last `<code><em>…</em></code>` before the next
      example, unless the lead-in states the answer up front ("This map
      contains **5** squares:"), as some days do for every example
    * when the text then walks through the example's lines one by one, each
      paragraph naming one line and stating one answer ("The barcode
      `o??v???y` requires a minimum of *five*"), each of those lines becomes
      an example too, if at least two do
    * a part with no examples of its own reuses the previous part's; part 1
      with none falls back to its first block

  Given your puzzle input, a block that isn't in its shape (see
  `fits_input?/2`) isn't an example, however the text introduces it: an
  example input goes through the same solution as the puzzle input, so it's
  written in the same characters, where an illustration of the answer usually
  isn't. Its answer then goes to the example before it. If none of a part's
  candidates fit, the shape can't tell them apart, so they all stay.

  When an answer isn't clear it's left out, so the test gets a placeholder,
  not a wrong number. Still, check what lands in the test.
  """

  alias Aoc.Input

  def path(year, day), do: Path.join([Input.root(), "#{year}", "#{Aoc.Puzzle.pad(day)}.html"])

  @doc "The page's HTML, from the cache unless `refresh: true`."
  def read!(year, day, opts \\ []) do
    path = path(year, day)

    if File.exists?(path) and not Keyword.get(opts, :refresh, false) do
      File.read!(path)
    else
      Input.ensure_unlocked!(year, day)
      html = Input.get!("/#{year}/day/#{day}", "#{year} day #{day} puzzle page")
      File.mkdir_p!(Path.dirname(path))
      File.write!(path, html)
      html
    end
  end

  @doc """
  One map per part available on the page:
  `%{part: 1, examples: [%{input: "...", answer: "14" | nil}], accepted: "1234" | nil}`.

  Each example's `answer` is `nil` when the page doesn't make it clear; better
  a blank to fill in than a wrong number. `accepted` is your puzzle answer,
  once the site has accepted it. A part with no examples of its own reuses the
  previous part's, with `examples_from: 1` noting where they came from.

  Pass `input:` your puzzle input to drop blocks that don't fit its shape.
  """
  def parts(html, opts \\ []) do
    accepted = accepted(html)
    shape = if input = opts[:input], do: shape(input)

    ~r{<article class="day-desc">(.*?)</article>}s
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.with_index(1)
    |> Enum.map_reduce(nil, fn {[article], part}, previous ->
      nodes = nodes(article)

      info =
        case {examples(nodes, shape), previous} do
          {[_ | _] = examples, _} ->
            %{part: part, examples: examples}

          {[], %{} = prev} ->
            %{
              part: part,
              examples: refer_back(prev.examples, last_answer(nodes)),
              examples_from: prev.part
            }

          {[], nil} ->
            %{part: part, examples: first_block(nodes, shape)}
        end
        |> Map.put(:accepted, Enum.at(accepted, part - 1))

      {info, if(Map.has_key?(info, :examples_from), do: previous, else: info)}
    end)
    |> elem(0)
  end

  @doc """
  Your accepted puzzle answers, in part order. The page shows "Your puzzle
  answer was …" under each part you've solved.
  """
  def accepted(html) do
    ~r{Your puzzle answer was <code>(.*?)</code>}s
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.map(fn [answer] -> answer |> text() |> String.trim() end)
  end

  # The article as a flat list of what matters: paragraphs, code blocks, lists.
  defp nodes(article) do
    ~r{<pre><code>.*?</code></pre>|<p>.*?</p>|<ul>.*?</ul>}s
    |> Regex.scan(article)
    |> Enum.map(fn
      ["<pre>" <> _ = pre] -> {:pre, pre}
      ["<p>" <> _ = p] -> {:p, p}
      ["<ul>" <> _ = ul] -> {:ul, Regex.scan(~r{<li>(.*?)</li>}s, ul, capture: :all_but_first)}
    end)
  end

  @number_words ~w(one two three four five six seven eight nine ten eleven twelve)

  # Examples, in page order. Two layouts:
  #
  #   * answer after (most days): blocks introduced by text that mentions an
  #     example; each one's answer is the last emphasized answer before the
  #     next example
  #   * answer before: the first example's lead-in states the answer ("each of
  #     these maps contains one square:"); then every block whose lead-in
  #     states one is an example with that answer
  #
  # Plus list items introduced as examples that hold an input and an
  # emphasized answer inline ("`roygbv` would travel a total of **11**").
  #
  # With the puzzle input's shape, examples that don't fit it are dropped (see
  # `fitting/2`) before answers are placed, so the answer after a dropped one
  # goes to the example before it.
  defp examples(nodes, shape) do
    {found, _intro, _forward?} =
      nodes
      |> Enum.with_index()
      |> Enum.reduce({[], nil, nil}, fn
        {{:p, p}, _i}, {found, _intro, forward?} ->
          {found, {:fresh, p}, forward?}

        # A block (or list) right after a lead-in that names its input inline
        # ("a program of `obbvb`:") illustrates that input.
        {{_block, _}, i}, {found, {:fresh, p}, forward?} = acc when is_binary(p) ->
          case introduces_example?(p) && inline_input(p) do
            input when is_binary(input) ->
              {forward?, answer} = answer_for(p, forward?)
              {[{i, input, answer} | found], {:used, p}, forward?}

            _ ->
              step(elem(Enum.at(nodes, i), 0), Enum.at(nodes, i), i, put_elem(acc, 1, {:used, p}))
          end

        {node, i}, acc ->
          step(elem(node, 0), node, i, acc)
      end)

    found = found |> Enum.reverse() |> fitting(shape)
    starts = Enum.map(found, fn {i, _, _} -> i end)

    found
    |> Enum.with_index()
    |> Enum.flat_map(fn {{i, input, answer}, n} ->
      stop = Enum.find(Enum.drop(starts, n + 1), length(nodes), &(&1 > i))
      between = Enum.slice(nodes, (i + 1)..(stop - 1)//1)
      answer = if answer == :after, do: last_answer(between), else: answer
      [%{input: input, answer: answer} | line_examples(input, between)]
    end)
  end

  # Some days walk through an example's lines one at a time before giving the
  # total: "The next barcode, `?rv`, ... would cost only **2**", "The barcode
  # `o??v???y` requires a minimum of *five* instructions". Each paragraph that
  # names exactly one line of the example and states exactly one answer makes
  # that line an example of its own, when at least two lines get one; a single
  # match is more likely an aside than a walkthrough.
  defp line_examples(input, between) do
    lines = String.split(input, "\n", trim: true)

    found =
      for {:p, p} <- between,
          [line] <- [p |> codes() |> Enum.filter(&(&1 in lines)) |> Enum.uniq()],
          [answer] <- [answers(p) ++ word_answers(p)] do
        %{input: line, answer: answer}
      end
      |> Enum.uniq_by(& &1.input)

    if length(lines) > 1 and length(found) >= 2, do: found, else: []
  end

  defp codes(html) do
    ~r{<code>([^<]+)</code>}
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.map(fn [code] -> text(code) end)
  end

  # An answer in emphasized words: "a minimum of <em>five</em> instructions".
  defp word_answers(html) do
    ~r{<em>(#{Enum.join(@number_words, "|")})</em>}i
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.map(fn [word] -> number_word(word) end)
  end

  defp number_word(word),
    do: to_string(Enum.find_index(@number_words, &(&1 == String.downcase(word))) + 1)

  defp step(:pre, {:pre, pre}, i, {found, {_, intro} = lead, forward?}) do
    stated = stated_answer(intro)

    cond do
      introduces_example?(intro) ->
        {forward?, answer} = answer_for(intro, forward?)
        {[{i, clean(pre), answer} | found], lead, forward?}

      forward? && stated ->
        {[{i, clean(pre), stated} | found], lead, forward?}

      true ->
        {found, lead, forward?}
    end
  end

  defp step(:ul, {:ul, items}, i, {found, {_, intro} = lead, forward?}) do
    inline =
      if text(last_sentence(intro)) =~ ~r/\bexamples\b/i, do: inline_examples(items), else: []

    {Enum.reverse(Enum.map(inline, fn {input, answer} -> {i, input, answer} end)) ++ found, lead,
     forward?}
  end

  defp step(_kind, _node, _i, acc), do: acc

  # The first example decides the layout: if its lead-in states the answer,
  # they all do.
  defp answer_for(intro, forward?) do
    stated = stated_answer(intro)
    forward? = if forward? == nil, do: stated != nil, else: forward?
    {forward?, if(forward?, do: stated, else: :after)}
  end

  # "suppose the robot had a program of `obbvb`:" names the input inline.
  defp inline_input(intro) do
    case Regex.run(~r{<code>([^<]+)</code>\s*:\s*$}, last_sentence(intro),
           capture: :all_but_first
         ) do
      [input] -> text(input)
      nil -> nil
    end
  end

  # The lead-in's last sentence, with tag attributes dropped so a tooltip's
  # punctuation can't split it.
  defp last_sentence(html) do
    html
    |> String.replace(~r{<(\w+)\s[^>]*>}, "<\\1>")
    |> String.replace(~r{</?p>}, "")
    |> String.split(~r/[.!?;]\s+/)
    |> List.last()
  end

  # "For example:" introduces one; "the example above" / "the same example"
  # points back at an earlier one, so what follows is just an illustration.
  defp introduces_example?(intro) do
    lead_in = intro |> last_sentence() |> text()

    lead_in =~ ~r/example/i and
      not (lead_in =~
             ~r/example (above|from before|from earlier)|(above|same|previous|earlier|first|original) example|(in|through|for) this example|\bthe example\b/i)
  end

  # The answer a lead-in states for the blocks after it, from its last
  # sentence, which ends with a colon: "This map contains **5** squares:" or
  # "each of these maps contains one square:".
  defp stated_answer(intro) do
    sentence = last_sentence(intro)
    words = Enum.join(@number_words, "|")

    cond do
      not (sentence |> text() |> String.trim() |> String.ends_with?(":")) ->
        nil

      answer = sentence |> answers() |> List.last() ->
        answer

      match = Regex.run(~r/\b(?:contains?|has|have|is|are)\s+(#{words})\b/i, text(sentence)) ->
        number_word(List.last(match))

      true ->
        nil
    end
  end

  # List items holding an input in `<code>` (the first, if several) and one
  # emphasized answer.
  defp inline_examples(items) do
    for [item] <- items,
        [answer] <- [answers(item)],
        [input] <- [Regex.run(~r{<code>([^<]*)</code>}, item, capture: :all_but_first)] do
      {text(input), answer}
    end
  end

  # A part with no examples of its own refers back to the previous part's. With
  # one, the part's answer is clearly its answer; with several, it isn't clear
  # which answer goes with which, so leave them all blank.
  defp refer_back([example], answer), do: [%{example | answer: answer}]
  defp refer_back(examples, _answer), do: Enum.map(examples, &%{&1 | answer: nil})

  # No block was introduced as an example: take the first block that fits the
  # input, if any.
  defp first_block(nodes, shape) do
    blocks = for {:pre, pre} <- nodes, do: clean(pre)

    case fitting(blocks, shape) do
      [input | _] -> [%{input: input, answer: last_answer(nodes)}]
      [] -> []
    end
  end

  @doc """
  Whether `text` could be an input like `input`: every character it uses
  appears in `input`, counting all letters and digits as one character, since
  an example's names and numbers needn't match yours, but its punctuation and
  layout must.

      iex> Aoc.Page.fits_input?("[9] [*9] [1->9]", "[/3] [*7] [8->2] [oct]")
      true
      iex> Aoc.Page.fits_input?("9: [9]", "[/3] [*7] [8->2] [oct]")
      false
  """
  def fits_input?(text, input), do: fits?(text, shape(input))

  # The candidates that fit the input's shape, unless none do: then the input
  # just doesn't happen to use every character the examples do (2024 Day 3's
  # corrupted memory is random punctuation), so the shape can't tell them
  # apart.
  defp fitting(candidates, shape) do
    case Enum.filter(candidates, &fits?(input_of(&1), shape)) do
      [] -> candidates
      fit -> fit
    end
  end

  defp input_of({_i, input, _answer}), do: input
  defp input_of(input) when is_binary(input), do: input

  defp fits?(_text, nil), do: true
  defp fits?(text, shape), do: MapSet.subset?(shape(text), shape)

  # The characters a text is made of, letters and digits as one, line breaks
  # aside.
  defp shape(text) do
    for c <- String.graphemes(text), c not in ["\n", "\r", "\r\n"], into: MapSet.new() do
      if c =~ ~r/^[[:alnum:]]$/u, do: :alnum, else: c
    end
  end

  defp clean(code), do: code |> text() |> String.trim_trailing() |> Kernel.<>("\n")

  defp last_answer(nodes) do
    nodes
    |> Enum.flat_map(fn
      {:p, p} -> answers(p)
      {:ul, items} -> Enum.flat_map(items, fn [item] -> answers(item) end)
      {:pre, _} -> []
    end)
    |> List.last()
  end

  # Emphasized code is how the site marks answers: `<code><em>42</em></code>`,
  # or the end of a calculation, `<code>9 * 14 * 9 = <em>1134</em></code>`.
  defp answers(html) do
    ~r{<code>[^<]*<em>([^<]*)</em></code>|<em><code>([^<]*)</code></em>}
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.map(fn captures -> captures |> Enum.join() |> text() |> String.trim() end)
    |> Enum.reject(&(&1 == ""))
  end

  # Strip tags and decode the handful of entities the site uses.
  defp text(html) do
    html
    |> String.replace(~r/<[^>]+>/, "")
    |> String.replace(["&lt;", "&gt;", "&quot;", "&#39;", "&#x27;", "&amp;"], fn
      "&lt;" -> "<"
      "&gt;" -> ">"
      "&quot;" -> "\""
      "&amp;" -> "&"
      _apostrophe -> "'"
    end)
  end
end
