defmodule AocTest.Y2026.D6 do
  use ExUnit.Case, async: false

  alias Aoc.Y2026.D6, as: Solver
  setup do: IO.puts("\n")

  @example ~S"""
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  """

  describe "Example case" do
    test "part 1" do
      assert Solver.part1(@example) == 6
    end

    test "part 2" do
      assert Solver.part2(@example) == "12,22"
    end
  end
end
