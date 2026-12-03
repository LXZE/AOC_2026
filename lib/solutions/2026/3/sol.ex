defmodule Aoc.Y2026.D3 do
  import Aoc.Util

  @type pos :: {pos_integer(), pos_integer()}
  @type pair :: {pos(), pos()}

  @spec get_trees(String.t()) :: list(pos())
  def get_trees(input) do
    parse_input(input)
    |> Enum.with_index()
    |> Enum.flat_map(fn {row, row_idx} ->
      String.graphemes(row)
      |> Enum.with_index()
      |> Enum.map(fn {cell, col_idx} ->
        if cell == ".", do: nil, else: {row_idx, col_idx}
      end)
      |> Enum.reject(&is_nil/1)
    end)
  end

  @spec combi([any()]) :: list({any(), any()})
  def combi(list) when length(list) < 2, do: []

  def combi([curr | tail]) do
    for elem <- tail do
      {curr, elem}
    end ++ combi(tail)
  end

  @spec is_valid_square(pair(), pair(), MapSet.t(pos())) :: boolean()
  def is_valid_square({a, b}, {c, d}, set) do
    top_right = {a, d}
    bot_left = {c, b}

    # not same row same col
    # has other members
    # is_square
    not (a == c or b == d) and
      MapSet.member?(set, top_right) and
      MapSet.member?(set, bot_left) and
      c - a == d - b
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    trees = get_trees(input)
    trees_set = MapSet.new(trees)

    combi(trees)
    |> Enum.count(fn {a, b} -> is_valid_square(a, b, trees_set) end)
  end

  @spec distance(pos(), pos()) :: non_neg_integer()
  def distance({a, b}, {c, d}), do: abs(c - a) + abs(d - b)

  @spec filter_combi([pos()]) :: integer()
  def filter_combi(trees) do
    limit = length(trees) - 1
    trees_set = MapSet.new(trees)

    map_list =
      trees
      |> Enum.with_index(fn e, i -> {i, e} end)
      |> Map.new()

    for(ia <- 0..limit, ib <- (ia + 1)..limit//1, do: [ia, ib])
    |> Enum.count(fn arr ->
      [tl, tr] = Enum.map(arr, &map_list[&1])
      {tl_row, tl_col} = tl
      {tr_row, tr_col} = tr

      d_row = tr_row - tl_row
      d_col = tr_col - tl_col

      bl = {tl_row + d_col, tl_col - d_row}
      {bl_row, bl_col} = bl
      br = {bl_row + d_row, bl_col + d_col}

      Enum.all?([bl, br], &MapSet.member?(trees_set, &1)) and
        distance(tl, tr) == distance(tl, bl) and
        distance(tr, br) == distance(bl, br) and
        distance(tl, br) == distance(tr, bl)
    end)
    # div2 because pair scans from top -> bot, l -> r
    # means that 2 pairs of square match criterias (tl, tr) & (tr, br)
    |> div(2)
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    get_trees(input)
    |> filter_combi()
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
