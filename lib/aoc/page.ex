defmodule Aoc.Page do
  @moduledoc """
  Puzzle description pages, used to pre-fill tests with each part's example.

  Pages are cached at `inputs/YYYY/DD.html` (gitignored with the inputs, so
  puzzle text is never committed). Part 2 only appears on the page after you
  solve part 1, and your answers only after you solve each part, so
  `refresh: true` re-downloads it.

  Extracting the example is a heuristic that fits most days:

    * the example is the first `<pre><code>` block introduced by text that
      mentions "example", skipping illustrations, diagrams, and blocks that
      refer back to "the example above"; failing that, part 2 reuses part 1's
      example and part 1 takes its first block
    * its answer is the last `<code><em>…</em></code>` in that part

  Days with several examples, or an answer buried in prose, can come out
  wrong or empty, so check what lands in the test.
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
  `%{part: 1, example: "..." | nil, answer: "14" | nil, accepted: "1234" | nil}`.

  `answer` is the example's answer; `accepted` is your puzzle answer, once the
  site has accepted it. A part without its own code block reuses the previous
  part's example, with `example_from: 1` noting where it came from.
  """
  def parts(html) do
    accepted = accepted(html)

    ~r{<article class="day-desc">(.*?)</article>}s
    |> Regex.scan(html, capture: :all_but_first)
    |> Enum.with_index(1)
    |> Enum.map_reduce(nil, fn {[article], part}, previous ->
      answer = last_answer(article)

      info =
        case {example(article), previous} do
          {{:example, code}, _} ->
            %{part: part, example: code, answer: answer}

          {{:other, _code}, %{} = prev} ->
            %{part: part, example: prev.example, example_from: prev.part, answer: answer}

          {{:other, code}, nil} ->
            %{part: part, example: code, answer: answer}

          {nil, %{} = prev} ->
            %{part: part, example: prev.example, example_from: prev.part, answer: answer}

          {nil, nil} ->
            %{part: part, example: nil, answer: answer}
        end
        |> Map.put(:accepted, Enum.at(accepted, part - 1))

      {info, if(Map.has_key?(info, :example_from), do: previous, else: info)}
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

  # {:example, code} for the first block introduced as an example,
  # {:other, code} for the first block otherwise, nil when there are none.
  defp example(article) do
    blocks =
      Regex.scan(~r{((?:[^<]|<(?!pre>))*?)<pre><code>(.*?)</code></pre>}s, article,
        capture: :all_but_first
      )

    labelled =
      Enum.find_value(blocks, fn [before, code] ->
        lead_in = before |> text() |> String.slice(-150, 150)
        if introduces_example?(lead_in), do: {:example, clean(code)}
      end)

    cond do
      labelled -> labelled
      blocks != [] -> {:other, blocks |> hd() |> List.last() |> clean()}
      true -> nil
    end
  end

  # "For example:" introduces one; "the example above" / "the same example"
  # points back at an earlier one, so what follows is just an illustration.
  defp introduces_example?(lead_in) do
    lead_in =~ ~r/example/i and
      not (lead_in =~
             ~r/example (above|from before|from earlier)|(above|same|previous|earlier) example/i)
  end

  defp clean(code), do: code |> text() |> String.trim_trailing() |> Kernel.<>("\n")

  defp last_answer(article) do
    ~r{<code><em>(.*?)</em></code>|<em><code>(.*?)</code></em>}s
    |> Regex.scan(article, capture: :all_but_first)
    |> Enum.map(fn captures -> captures |> Enum.join() |> text() |> String.trim() end)
    |> Enum.reject(&(&1 == ""))
    |> List.last()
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
