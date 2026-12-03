defmodule AocTest.Y2026.D3 do
  use ExUnit.Case, async: false

  alias Aoc.Y2026.D3, as: Solver
  setup do: IO.puts("\n")

  @example_1s [
    ~S"""
    #...#
    .....
    .....
    .....
    #...#
    """,
    ~S"""
    .#..#
    .....
    .....
    .#..#
    .....
    """,
    ~S"""
    .....
    .....
    .##..
    .##..
    .....
    """,
    ~S"""
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """
  ]

  @example1_1 ~S"""
  #.#.#
  .....
  #.#.#
  .....
  #.#.#
  """

  @example1_2 ~S"""
  #####
  #####
  #####
  #####
  #####
  """

  @example2_1s [
    ~S"""
    #...#
    .....
    .....
    .....
    #...#
    """,

    ~S"""
    .#...
    ....#
    .....
    #....
    ...#.
    """,

    ~S"""
    ..#..
    .....
    #...#
    .....
    ..#..
    """,

    ~S"""
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    """
  ]

  @example2_6s [
    ~S"""
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
    """,

    ~S"""
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    """
  ]

  @example2_5 ~S"""
  #.###
  .##.#
  ##.##
  .#.#.
  .##.#
  """

  @example2_196 ~S"""
  #######
  #######
  #######
  #######
  #######
  #######
  #######
  """

  describe "Example case" do
    test "part 1" do
      for elem <- @example_1s do
        assert Solver.part1(elem) == 1
      end

      assert Solver.part1(@example1_1) == 5
      assert Solver.part1(@example1_2) == 30
    end

    test "part 2" do
      for elem <- @example2_1s do
        assert Solver.part2(elem) == 1
      end

      for elem <- @example2_6s do
        assert Solver.part2(elem) == 6
      end

      assert Solver.part2(@example2_5) == 5
      assert Solver.part2(@example2_196) == 196
    end
  end
end
