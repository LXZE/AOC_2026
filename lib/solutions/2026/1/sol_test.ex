defmodule AocTest.Y2026.D1 do
  use ExUnit.Case, async: false

  alias Aoc.Y2026.D1, as: Solver
  setup do: IO.puts("\n")

  @example ~S"""
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  describe "Example case" do
    test "part 1" do
      assert Solver.part1(@example) == 186276
    end

    test "part 2" do
      assert Solver.part2(@example) == 193050
    end
  end
end
