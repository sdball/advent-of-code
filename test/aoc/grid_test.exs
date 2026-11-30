defmodule Aoc.GridTest do
  use ExUnit.Case, async: true
  doctest Aoc.Grid

  test "render/3 fills gaps with blank" do
    assert Aoc.Grid.render(%{{0, 0} => "#", {1, 2} => "#"}, & &1, ".") == "#..\n..#"
  end
end
