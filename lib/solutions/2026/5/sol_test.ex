defmodule AocTest.Y2026.D5 do
  use ExUnit.Case, async: false

  alias Aoc.Y2026.D5, as: Solver
  setup do: IO.puts("\n")

  @example ~S"""
  [9] [*9] [/2] [1->9] [oct] [bksp]
  """

  describe "Example case" do
    test "part 1" do
      assert Solver.part1(@example) == 4268
    end

    test "part 2" do
      assert Solver.part2(@example) == 35332647
    end
  end
end
