defmodule Aoc.ExamplesTest do
  use ExUnit.Case, async: true

  alias Aoc.{Examples, Page}

  # The real template, so these tests follow any change to it.
  @scaffold EEx.eval_file(
              Path.expand("../../priv/templates/test.exs.eex", __DIR__),
              assigns: [
                module: "Aoc.Y2099.Day01",
                pad: "01",
                year: 2099,
                day: 1,
                url: "https://adventofcode.com/2099/day/1"
              ]
            )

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

    test "attaches each accepted answer to its part" do
      html =
        article("<p>For example:</p><pre><code>a</code></pre><p><code><em>1</em></code></p>") <>
          "<p>Your puzzle answer was <code>11420235</code>.</p>" <>
          article("<p>For example:</p><pre><code>b</code></pre><p><code><em>2</em></code></p>")

      assert [%{part: 1, accepted: "11420235"}, %{part: 2, accepted: nil}] = Page.parts(html)
      assert Page.accepted(html) == ["11420235"]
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

      assert filled =~ ~s(    @input ~S"""\n      a b\n\n    c\n    """\n)
      assert filled =~ "Day01.part1(@input) == 14"
      assert filled =~ ~s(@tag :skip\n    test "part 2")
      assert Enum.any?(notes, &(&1 =~ "part 2 isn't on the page yet"))

      {module_example, _} =
        Code.eval_string(~s(~S"""\n      a b\n\n    c\n    """), [], __ENV__)

      assert module_example == "  a b\n\nc\n"
    end

    test "fills part 2 with its own example in a new describe, unskipping the test" do
      parts = [
        %{part: 1, example: "a\n", answer: "1"},
        %{part: 2, example: "b\n", answer: "CMZ"}
      ]

      {filled, _notes} = Examples.fill(@scaffold, parts)

      assert filled =~ """
               describe "example 1" do
                 @input ~S\"""
                 a
                 \"""

                 test "part 1" do
                   assert Day01.part1(@input) == 1
                 end
               end

               describe "example 2" do
                 @input ~S\"""
                 b
                 \"""

                 test "part 2" do
                   assert Day01.part2(@input) == "CMZ"
                 end
               end
             """

      refute filled =~ "@tag :skip"
      # Running again changes nothing.
      assert {^filled, _} = Examples.fill(filled, parts)
    end

    test "part 2's own example goes after any examples added by hand" do
      by_hand = """
        describe "example 2" do
          @input ~S\"""
          c
          \"""

          test "part 1" do
            assert Day01.part1(@input) == 5
          end
        end

      """

      scaffold =
        String.replace(@scaffold, "  # Accepted answers", by_hand <> "  # Accepted answers")

      parts = [
        %{part: 1, example: "a\n", answer: "1"},
        %{part: 2, example: "b\n", answer: "2"}
      ]

      {filled, notes} = Examples.fill(scaffold, parts)

      assert filled =~ ~r/"example 1".*"example 2".*"example 3".*"puzzle input"/s
      assert filled =~ ~s(describe "example 3" do\n    @input ~S"""\n    b\n)
      assert filled =~ "Day01.part2(@input) == 2"
      assert ~s|part 2 example: its own (describe "example 3")| in notes
    end

    test "part 2 without an example of its own falls back to part 1's" do
      parts = [
        %{part: 1, example: nil, answer: nil},
        %{part: 2, example: nil, answer: "2"}
      ]

      {filled, _notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part2(@input) == 2"
      refute filled =~ "example 2"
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

    test "records accepted answers in the puzzle input tests" do
      parts = [
        %{part: 1, example: "a\n", answer: "1", accepted: "11420235"},
        %{part: 2, example: "a\n", example_from: 1, answer: "2", accepted: "ABC"}
      ]

      {filled, notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part1(Aoc.Input.read!(2099, 1)) == 11420235\n"
      assert filled =~ ~s|Day01.part2(Aoc.Input.read!(2099, 1)) == "ABC"\n|
      assert "part 1 puzzle answer: 11420235" in notes
      refute Enum.any?(notes, &(&1 =~ "after each star"))
    end

    test "leaves an unaccepted part's answer as a placeholder, with a reminder" do
      parts = [
        %{part: 1, example: "a\n", answer: "1", accepted: "7"},
        %{part: 2, example: "a\n", example_from: 1, answer: "2", accepted: nil}
      ]

      {filled, notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part1(Aoc.Input.read!(2099, 1)) == 7\n"
      assert filled =~ "Day01.part2(Aoc.Input.read!(2099, 1)) == :answer\n"
      assert Enum.any?(notes, &(&1 =~ "run `mix aoc.new` again after each star"))
    end

    test "leaves recorded puzzle answers alone" do
      parts = [%{part: 1, example: "a\n", answer: "1", accepted: "7"}]
      edited = String.replace(@scaffold, "read!(2099, 1)) == :answer", "read!(2099, 1)) == 8")

      {filled, _} = Examples.fill(edited, parts)

      assert filled =~ "== 8\n"
      refute filled =~ "== 7"
    end

    test "literal/1 keeps integers bare and quotes everything else" do
      assert Examples.literal("42") == "42"
      assert Examples.literal("-7") == "-7"
      assert Examples.literal("CMZ") == ~s("CMZ")
    end
  end
end
