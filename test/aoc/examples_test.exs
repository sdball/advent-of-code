defmodule Aoc.ExamplesTest do
  use ExUnit.Case, async: true

  alias Aoc.{Examples, Page}

  doctest Aoc.Page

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

  defp examples(html, part \\ 1) do
    html |> Page.parts() |> Enum.find(&(&1.part == part)) |> Map.fetch!(:examples)
  end

  describe "Page.parts/1" do
    test "takes the block introduced as an example, not an earlier illustration" do
      html =
        article("""
        <p>Like this:</p><pre><code>..X..</code></pre>
        <p>For example:</p><pre><code>MMS&lt;X
        AMX</code></pre>
        <p>There are <code><em>3</em></code> in total, not <code>4</code>.</p>
        """)

      assert examples(html) == [%{input: "MMS<X\nAMX\n", answer: "3"}]
    end

    test "each example takes the last answer before the next example" do
      html =
        article("""
        <p>For example:</p><pre><code>a</code></pre>
        <p>That makes <code><em>1</em></code>, then <code><em>2</em></code>.</p>
        <p>Here is a larger example:</p><pre><code>b</code></pre>
        <p>After step 1:</p><pre><code>b'</code></pre>
        <p>That makes <code><em>20</em></code>.</p>
        """)

      assert examples(html) == [%{input: "a\n", answer: "2"}, %{input: "b\n", answer: "20"}]
    end

    test "a lead-in can state the answer for the blocks after it, in digits or words" do
      html =
        article("""
        <p>For example, each of these maps contains one square:</p>
        <pre><code>a</code></pre><pre><code>b</code></pre>
        <p>These maps each contain two squares:</p><pre><code>c</code></pre>
        <p>This map contains <code><em>6</em></code> squares (a <span title="Why? Because.">medium</span> one):</p>
        <pre><code>d</code></pre>
        """)

      assert examples(html) == [
               %{input: "a\n", answer: "1"},
               %{input: "b\n", answer: "1"},
               %{input: "c\n", answer: "2"},
               %{input: "d\n", answer: "6"}
             ]
    end

    test "prose that takes an example's lines one at a time makes each an example" do
      html =
        article("""
        <p>For example:</p><pre><code>aab
        ?b
        ccc</code></pre>
        <p>So <code>aab</code> needs <code>aab</code>, which is <code><em>3</em></code>.</p>
        <p>The line <code>?b</code> needs <em>one</em>, like <code>b</code> (or <em>any</em> other).</p>
        <p>In total, that's <code><em>5</em></code>.</p>
        """)

      assert examples(html) == [
               %{input: "aab\n?b\nccc\n", answer: "5"},
               %{input: "aab", answer: "3"},
               %{input: "?b", answer: "1"}
             ]
    end

    test "one line named with an answer is an aside, not a walkthrough" do
      html =
        article("""
        <p>For example:</p><pre><code>aab
        ccc</code></pre>
        <p>The line <code>aab</code> counts <code><em>3</em></code>.</p>
        <p>In total, that's <code><em>5</em></code>.</p>
        """)

      assert examples(html) == [%{input: "aab\nccc\n", answer: "5"}]
    end

    test "list items introduced as examples hold an input and its answer" do
      html =
        article("""
        <p>For example:</p><pre><code>main</code></pre><p>Total <code><em>16</em></code>.</p>
        <p>Here are a few more examples:</p>
        <ul>
        <li>A robot with program <code>roygbv</code> travels <code><em>11</em></code>.</li>
        <li><code>vrvbvg</code> could be rearranged into <code>rvvvbg</code>, a total of <code><em>33</em></code>.</li>
        </ul>
        """)

      assert examples(html) == [
               %{input: "main\n", answer: "16"},
               %{input: "roygbv", answer: "11"},
               %{input: "vrvbvg", answer: "33"}
             ]
    end

    test "a list that steps through one example isn't a list of examples" do
      html =
        article("""
        <p>For example:</p><pre><code>3 4</code></pre>
        <p>In the example list above, the distances would be:</p>
        <ul><li>Between <code>1</code> and <code>3</code> is <code><em>2</em></code>.</li></ul>
        <p>A total of <code><em>11</em></code>.</p>
        """)

      assert examples(html) == [%{input: "3 4\n", answer: "11"}]
    end

    test "a lead-in that names its input inline makes that the example" do
      html =
        article("""
        <p>For example, suppose the robot had a program of <code>obbvb</code>:</p>
        <pre><code>roygbv
        ^</code></pre>
        <p>It travels a total of <code><em>16</em></code>.</p>
        """)

      assert examples(html) == [%{input: "obbvb", answer: "16"}]
    end

    test "blocks that refer back to an example are illustrations" do
      html =
        article("""
        <p>For example:</p><pre><code>a</code></pre>
        <p>The first example has two antennas, so it looks like this:</p><pre><code>a#</code></pre>
        <p>In the example above, it's <code><em>14</em></code>.</p>
        """)

      assert examples(html) == [%{input: "a\n", answer: "14"}]
    end

    test "an answer at the end of a calculation counts" do
      html =
        article(
          "<p>For example:</p><pre><code>a</code></pre><p>So <code>9 * 14 = <em>126</em></code>.</p>"
        )

      assert examples(html) == [%{input: "a\n", answer: "126"}]
    end

    test "part 2 reuses part 1's example when it only refers back to it" do
      html =
        article(
          "<p>For example:</p><pre><code>1 2</code></pre><p>Total <code><em>3</em></code>.</p>"
        ) <>
          article(
            "<p>In the example above, look:</p><pre><code>1 *</code></pre><p>Now <code><em>2</em></code>.</p>"
          )

      assert [_, %{part: 2, examples: [%{input: "1 2\n", answer: "2"}], examples_from: 1}] =
               Page.parts(html)
    end

    test "part 2 referring back to several examples leaves their answers blank" do
      html =
        article("""
        <p>For example:</p><pre><code>a</code></pre><p><code><em>1</em></code></p>
        <p>Here is a larger example:</p><pre><code>b</code></pre><p><code><em>2</em></code></p>
        """) <> article("<p>The first example above now gives <code><em>5</em></code>.</p>")

      assert examples(html, 2) == [%{input: "a\n", answer: nil}, %{input: "b\n", answer: nil}]
    end

    test "part 2 with a new example uses it" do
      html =
        article("<p>For example:</p><pre><code>a</code></pre><p><code><em>1</em></code></p>") <>
          article(
            "<p>Consider this new example:</p><pre><code>b</code></pre><p><code><em>2</em></code></p>"
          )

      assert [_, %{part: 2, examples: [%{input: "b\n", answer: "2"}]} = part2] = Page.parts(html)
      refute Map.has_key?(part2, :examples_from)
    end

    test "attaches each accepted answer to its part" do
      html =
        article("<p>For example:</p><pre><code>a</code></pre><p><code><em>1</em></code></p>") <>
          "<p>Your puzzle answer was <code>11420235</code>.</p>" <>
          article("<p>For example:</p><pre><code>b</code></pre><p><code><em>2</em></code></p>")

      assert [%{part: 1, accepted: "11420235"}, %{part: 2, accepted: nil}] = Page.parts(html)
      assert Page.accepted(html) == ["11420235"]
    end

    test "a block not in the puzzle input's shape isn't an example; its answer goes back" do
      html =
        article("""
        <p>For example, suppose you had these buttons:</p><pre><code>[9] [*9] [oct]</code></pre>
        <p>You could get these (each with an example method):</p>
        <pre><code>0: (none)
        9: [9]</code></pre>
        <p>The sum is <code><em>9</em></code>.</p>
        """)

      # Without the input, the prose alone takes the illustration for an example.
      assert examples(html) == [
               %{input: "[9] [*9] [oct]\n", answer: nil},
               %{input: "0: (none)\n9: [9]\n", answer: "9"}
             ]

      assert [%{part: 1, examples: [%{input: "[9] [*9] [oct]\n", answer: "9"}]}] =
               Page.parts(html, input: "[/3] [*7] [bksp] [oct]\n")
    end

    test "when no candidate fits the puzzle input's shape, they all stay" do
      html =
        article(
          "<p>For example:</p><pre><code>mul(2,4)_don't()</code></pre><p>Sum <code><em>8</em></code>.</p>"
        )

      assert [%{part: 1, examples: [%{input: "mul(2,4)_don't()\n", answer: "8"}]}] =
               Page.parts(html, input: "mul(3,5)!don't()\n")
    end

    test "with no example introduced, the first block that fits the input is used" do
      html =
        article(
          "<p>Like this:</p><pre><code>0: [9]</code></pre><pre><code>[9] [oct]</code></pre><p><code><em>9</em></code></p>"
        )

      assert [%{examples: [%{input: "[9] [oct]\n", answer: "9"}]}] =
               Page.parts(html, input: "[3] [bksp]\n")
    end

    test "no code blocks means no example" do
      assert examples(article("<p><code>(())</code> ends on floor 0.</p>")) == []
    end
  end

  describe "Examples.fill/2" do
    defp part(n, examples, extra \\ %{}) do
      Map.merge(
        %{
          part: n,
          examples: Enum.map(examples, fn {input, answer} -> %{input: input, answer: answer} end)
        },
        extra
      )
    end

    test "fills part 1 and notes that part 2 isn't out yet" do
      {filled, notes} = Examples.fill(@scaffold, [part(1, [{"  a b\n\nc\n", "14"}])])

      assert filled =~ ~s(    @input ~S"""\n      a b\n\n    c\n    """\n)
      assert filled =~ "Day01.part1(@input) == 14"
      assert filled =~ ~s(@tag :skip\n    test "part 2")
      assert "part 1: 1 example" in notes
      assert Enum.any?(notes, &(&1 =~ "part 2 isn't on the page yet"))

      {module_example, _} =
        Code.eval_string(~s(~S"""\n      a b\n\n    c\n    """), [], __ENV__)

      assert module_example == "  a b\n\nc\n"
    end

    test "gives each example its own describe, leaving unclear answers as :expected" do
      {filled, notes} = Examples.fill(@scaffold, [part(1, [{"a\n", "1"}, {"b\n", nil}])])

      assert filled =~
               ~r/"example 1".*part1\(@input\) == 1.*"example 2".*part1\(@input\) == :expected.*"puzzle input"/s

      assert "part 1: 1 answer not clear from the page; fill in :expected" in notes
    end

    test "places part 2's examples by input: alongside part 1's, or in a new describe" do
      parts = [
        part(1, [{"a\n", "1"}, {"b\n", "2"}]),
        part(2, [{"b\n", "20"}, {"c\n", "CMZ"}])
      ]

      {filled, notes} = Examples.fill(@scaffold, parts)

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

                 test "part 1" do
                   assert Day01.part1(@input) == 2
                 end

                 test "part 2" do
                   assert Day01.part2(@input) == 20
                 end
               end

               describe "example 3" do
                 @input ~S\"""
                 c
                 \"""

                 test "part 2" do
                   assert Day01.part2(@input) == "CMZ"
                 end
               end
             """

      refute filled =~ "@tag :skip"
      assert "part 2: 2 examples (1 alongside part 1's, 1 new)" in notes
      # Running again changes nothing.
      assert {^filled, _} = Examples.fill(filled, parts)
    end

    test "part 2 reusing example 1 fills in its placeholder test" do
      parts = [part(1, [{"a\n", "1"}]), part(2, [{"a\n", "2"}], %{examples_from: 1})]

      {filled, _notes} = Examples.fill(@scaffold, parts)

      assert filled =~ ~s|    test "part 2" do\n      assert Day01.part2(@input) == 2\n|
      refute filled =~ "@tag :skip"
      refute filled =~ "example 2"
    end

    test "an example's @input can be set above its describe, as tests read the last one set" do
      {filled, _notes} = Examples.fill(@scaffold, [part(1, [{"a\n", "1"}])])

      # Moved up to share with other tests, as for 2026 day 7.
      moved =
        filled
        |> String.replace(~s(    @input ~S"""\n    a\n    """\n\n), "", global: false)
        |> String.replace(
          "  # Examples from",
          ~s(  @input ~S"""\n  a\n  """\n\n  # Examples from)
        )

      refute moved =~ ~s(describe "example 1" do\n    @input)

      {refilled, notes} = Examples.fill(moved, [part(1, [{"a\n", "1"}]), part(2, [{"a\n", "2"}])])

      assert refilled =~ ~s|    test "part 2" do\n      assert Day01.part2(@input) == 2\n|
      refute refilled =~ "example 2"
      assert "part 2: 1 example (1 alongside part 1's, 0 new)" in notes
    end

    test "an example describe with no @input set anywhere matches no example" do
      scaffold =
        String.replace(@scaffold, ~s(    @input ~S"""\n    """\n), "", global: false)

      refute scaffold =~ "@input ~S"

      {filled, _notes} = Examples.fill(scaffold, [part(1, [{"a\n", "1"}])])

      assert filled =~ ~r/"example 2" do\n    @input ~S"""\n    a\n.*part1\(@input\) == 1/s
    end

    test "new describes go after any examples added by hand" do
      by_hand = """
        describe "example 2" do
          @input "c"

          test "part 1" do
            assert Day01.part1(@input) == 5
          end
        end

      """

      scaffold =
        String.replace(@scaffold, "  # Accepted answers", by_hand <> "  # Accepted answers")

      {filled, _notes} =
        Examples.fill(scaffold, [part(1, [{"a\n", "1"}]), part(2, [{"b\n", "2"}])])

      assert filled =~ ~r/"example 1".*"example 2".*"example 3".*"puzzle input"/s
      assert filled =~ ~s(describe "example 3" do\n    @input ~S"""\n    b\n)
    end

    test "a one-line inline example becomes a plain string" do
      {filled, _notes} =
        Examples.fill(@scaffold, [part(1, [{"main\n", "16"}, {~s(say "hi"), "11"}])])

      assert filled =~ ~s(    @input "say \\"hi\\""\n)
      assert {:ok, _} = Code.string_to_quoted(filled)
    end

    test "leaves edited tests alone, so running again is safe" do
      parts = [part(1, [{"a\n", "1"}]), part(2, [{"a\n", "2"}], %{examples_from: 1})]

      {once, _} = Examples.fill(@scaffold, parts)
      edited = String.replace(once, "== 1", "== 999")

      assert {^edited, _} = Examples.fill(edited, parts)
    end

    test "records accepted answers in the puzzle input tests" do
      parts = [
        part(1, [{"a\n", "1"}], %{accepted: "11420235"}),
        part(2, [{"a\n", "2"}], %{examples_from: 1, accepted: "ABC"})
      ]

      {filled, notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part1(Aoc.Input.read!(2099, 1)) == 11420235\n"
      assert filled =~ ~s|Day01.part2(Aoc.Input.read!(2099, 1)) == "ABC"\n|
      assert "part 1 puzzle answer: 11420235" in notes
      refute Enum.any?(notes, &(&1 =~ "after each star"))
    end

    test "leaves an unaccepted part's answer as a placeholder, with a reminder" do
      parts = [
        part(1, [{"a\n", "1"}], %{accepted: "7"}),
        part(2, [{"a\n", "2"}], %{examples_from: 1, accepted: nil})
      ]

      {filled, notes} = Examples.fill(@scaffold, parts)

      assert filled =~ "Day01.part1(Aoc.Input.read!(2099, 1)) == 7\n"
      assert filled =~ "Day01.part2(Aoc.Input.read!(2099, 1)) == :answer\n"
      assert Enum.any?(notes, &(&1 =~ "run `mix aoc.new` again after each star"))
    end

    test "leaves recorded puzzle answers alone" do
      edited = String.replace(@scaffold, "read!(2099, 1)) == :answer", "read!(2099, 1)) == 8")

      {filled, _} = Examples.fill(edited, [part(1, [{"a\n", "1"}], %{accepted: "7"})])

      assert filled =~ "== 8\n"
      refute filled =~ "== 7"
    end

    test "notes when the page has no example" do
      {filled, notes} = Examples.fill(@scaffold, [part(1, [])])

      assert filled == @scaffold
      assert "no example found on the page; paste it in" in notes
    end

    test "literal/1 keeps integers bare and quotes everything else" do
      assert Examples.literal("42") == "42"
      assert Examples.literal("-7") == "-7"
      assert Examples.literal("CMZ") == ~s("CMZ")
    end
  end
end
