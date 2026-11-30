defmodule Aoc.ExamplesTest do
  use ExUnit.Case, async: true

  alias Aoc.{Examples, Page}

  @scaffold """
  defmodule Aoc.Y2099.Day01Test do
    use ExUnit.Case, async: true

    alias Aoc.Y2099.Day01

    # The example from https://adventofcode.com/2099/day/1 (`mix aoc.example` fills these in)
    @example ~S\"""
    \"""

    test "part 1 example" do
      assert Day01.part1(@example) == :expected
    end

    @tag :skip
    test "part 2 example" do
      assert Day01.part2(@example) == :expected
    end
  end
  """

  defp article(body), do: ~s(<article class="day-desc">#{body}</article>)

  describe "Page.parts/1" do
    test "takes the block introduced as an example, not an earlier illustration" do
      html =
        article("""
        <p>Like this:</p><pre><code>..X..</code></pre>
        <p>For example:</p><pre><code>MMS&lt;X
        AMX</code></pre>
        <p>There are <code><em>3</em></code> in total, not <code>4</code>.</p>
        """)

      assert [%{part: 1, example: "MMS<X\nAMX\n", answer: "3"}] = Page.parts(html)
    end

    test "part 2 reuses part 1's example when it only refers back to it" do
      html =
        article(
          "<p>For example:</p><pre><code>1 2</code></pre><p>Total <code><em>3</em></code>.</p>"
        ) <>
          article(
            "<p>In the example above, look:</p><pre><code>1 *</code></pre><p>Now <code><em>2</em></code>.</p>"
          )

      assert [_, %{part: 2, example: "1 2\n", example_from: 1, answer: "2"}] = Page.parts(html)
    end

    test "part 2 with a new example uses it" do
      html =
        article("<p>For example:</p><pre><code>a</code></pre><p><code><em>1</em></code></p>") <>
          article(
            "<p>Consider this new example:</p><pre><code>b</code></pre><p><code><em>2</em></code></p>"
          )

      assert [_, %{part: 2, example: "b\n", answer: "2"} = part2] = Page.parts(html)
      refute Map.has_key?(part2, :example_from)
    end

    test "no code blocks means no example" do
      assert [%{example: nil, answer: nil}] =
               Page.parts(article("<p><code>(())</code> ends on floor 0.</p>"))
    end
  end

  describe "Examples.fill/2" do
    test "fills part 1 and notes that part 2 isn't out yet" do
      {filled, notes} =
        Examples.fill(@scaffold, [%{part: 1, example: "  a b\n\nc\n", answer: "14"}])

      assert filled =~ ~s(  @example ~S"""\n    a b\n\n  c\n  """\n)
      assert filled =~ "Day01.part1(@example) == 14"
      assert filled =~ ~s(@tag :skip\n  test "part 2 example")
      assert Enum.any?(notes, &(&1 =~ "part 2 isn't on the page yet"))

      {module_example, _} = Code.eval_string(~s(~S"""\n    a b\n\n  c\n  """), [], __ENV__)
      assert module_example == "  a b\n\nc\n"
    end

    test "fills part 2 with its own example, unskipping the test" do
      parts = [
        %{part: 1, example: "a\n", answer: "1"},
        %{part: 2, example: "b\n", answer: "CMZ"}
      ]

      {filled, _notes} = Examples.fill(@scaffold, parts)

      assert filled =~ ~s(@example_part2 ~S"""\n  b\n  """)
      assert filled =~ ~s|Day01.part2(@example_part2) == "CMZ"|
      refute filled =~ "@tag :skip"
    end

    test "part 2 without an example of its own falls back to part 1's" do
      parts = [
        %{part: 1, example: nil, answer: nil},
        %{part: 2, example: nil, answer: "2"}
      ]

      {filled, _notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part2(@example) == 2"
      refute filled =~ "@example_part2"
    end

    test "leaves edited tests alone, so running again is safe" do
      parts = [
        %{part: 1, example: "a\n", answer: "1"},
        %{part: 2, example: "a\n", example_from: 1, answer: "2"}
      ]

      {once, _} = Examples.fill(@scaffold, parts)
      edited = String.replace(once, "== 1", "== 999")

      assert {^edited, _} = Examples.fill(edited, parts)
    end

    test "literal/1 keeps integers bare and quotes everything else" do
      assert Examples.literal("42") == "42"
      assert Examples.literal("-7") == "-7"
      assert Examples.literal("CMZ") == ~s("CMZ")
    end
  end
end
