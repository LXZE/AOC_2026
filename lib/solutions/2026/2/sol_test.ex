defmodule AocTest.Y2026.D2 do
  use ExUnit.Case, async: false

  alias Aoc.Y2026.D2, as: Solver
  setup do: IO.puts("\n")

  @example1 ~S"obbvb"
  @example2 ~S"roygbv"
  @example3 ~S"vbgyor"
  @example4 ~S"vvvvvv"

  @example2_1 ~S"rybryb"
  @example2_2 ~S"vrvbvg"
  @example2_3 ~S"groovyyoyo"
  @example2_4 ~S"roygbvroygbvroygbv"

  describe "Example case" do
    test "part 1" do
      assert Solver.part1(@example1) == 16
      assert Solver.part1(@example2) == 11
      assert Solver.part1(@example3) == 30
      assert Solver.part1(@example4) == 35
    end

    test "part 2" do
      assert Solver.part2(@example2_1) == 32
      assert Solver.part2(@example2_2) == 33
      assert Solver.part2(@example2_3) == 55
      assert Solver.part2(@example2_4) == 103
    end
  end
end
