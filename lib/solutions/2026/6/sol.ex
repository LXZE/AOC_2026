defmodule Aoc.Y2026.D6 do
  import Aoc.Util

  @type conn_map :: %{integer() => MapSet.t(integer())}

  @spec get_connections(String.t()) :: conn_map()
  def get_connections(input) do
    parse_input(input)
    |> Enum.flat_map(fn row ->
      [hd | vals] =
        Regex.scan(~r/\d+/, row)
        |> Enum.map(&hd/1)
        |> Enum.map(&String.to_integer/1)

      for elem <- vals do
        {hd, elem}
      end
    end)
    |> Enum.reduce(%{}, fn {p, q}, map ->
      Map.update(map, p, MapSet.new([q]), &MapSet.put(&1, q))
      |> Map.update(q, MapSet.new([p]), &MapSet.put(&1, p))
    end)
  end

  @spec do_rm_edges(conn_map()) :: conn_map()
  def do_rm_edges(connections) do
    Enum.filter(connections, fn {_k, vs} -> MapSet.size(vs) < 4 end)
    |> Enum.reduce(connections, fn {rm_key, vs}, acc ->
      new_acc = Map.delete(acc, rm_key)

      Enum.reduce(vs, new_acc, fn v, acc2 ->
        if Map.has_key?(acc2, v) do
          Map.update!(acc2, v, &MapSet.delete(&1, rm_key))
        else
          acc2
        end
      end)
    end)
  end

  @spec recursive_remove(conn_map()) :: integer()
  def recursive_remove(conn) do
    res = do_rm_edges(conn)
    keys = Map.keys(res)

    if length(keys) != 1 do
      recursive_remove(res)
    else
      hd(keys)
    end
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    get_connections(input)
    |> recursive_remove()
  end

  @spec is_test?() :: boolean()
  def is_test?, do: "aoc.test" in System.argv()

  @spec bfs(conn_map(), integer(), MapSet.t(integer()), conn_map()) :: conn_map()
  def bfs(candidates, hop_count, seen, conns) do
    {next_hops, new_seen} =
      Enum.reduce(candidates[hop_count], {MapSet.new([]), seen}, fn node, {acc_set, acc_seen} ->
        next_hops =
          Enum.reject(conns[node], &MapSet.member?(acc_seen, &1))
          |> MapSet.new()

        {
          MapSet.union(acc_set, next_hops),
          MapSet.union(acc_seen, next_hops)
        }
      end)

    new_candidates = Map.put(candidates, hop_count + 1, next_hops)

    if MapSet.size(next_hops) == 0 do
      new_candidates
    else
      bfs(new_candidates, hop_count + 1, new_seen, conns)
    end
  end

  @spec get_dist_map(integer(), conn_map) :: %{integer() => integer()}
  def get_dist_map(start_node, connections) do
    bfs(%{0 => MapSet.new([start_node])}, 0, MapSet.new([start_node]), connections)
    |> Enum.reduce(%{}, fn {hop_count, nodes}, acc ->
      Enum.reduce(nodes, acc, fn node, acc2 ->
        Map.put(acc2, node, hop_count)
      end)
    end)
    |> Map.new()
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    connections = get_connections(input)

    target_node = if is_test?(), do: 7, else: 2026

    pinpoint_pos =
      if is_test?() do
        [{11, 20}, {10, 22}, {12, 20}]
      else
        [{47, 30}, {29, 59}, {56, 35}]
      end

    # get corner
    corners =
      Enum.filter(connections, &(MapSet.size(elem(&1, 1)) == 2))
      |> Enum.map(&elem(&1, 0))

    # find TL, TR
    corners =
      Enum.reduce(corners, %{}, fn corner, acc ->
        dist_map = get_dist_map(corner, connections)

        equal_idx =
          Enum.zip([1, 2, 3], pinpoint_pos)
          |> Enum.map(fn {node, {row, col}} ->
            # check which position this corner gonna yield the same from all known position
            [
              # TL
              dist_map[node] - row - col,
              # TR
              dist_map[node] - row + col,
              # BL
              dist_map[node] + row - col,
              # BR
              dist_map[node] + row + col
            ]
          end)
          |> Enum.zip()
          |> Enum.find_index(fn tup ->
            Tuple.to_list(tup) |> Enum.uniq() |> then(&(length(&1) == 1))
          end)

        case equal_idx do
          0 -> Map.put(acc, :TL, corner)
          1 -> Map.put(acc, :TR, corner)
          2 -> Map.put(acc, :BL, corner)
          3 -> Map.put(acc, :BR, corner)
        end
      end)

    corner_tl = corners[:TL]
    corner_tr = corners[:TR]

    dist_tl = get_dist_map(corner_tl, connections)
    dist_tr = get_dist_map(corner_tr, connections)
    width = dist_tl[corner_tr] + 1

    # find position of tl
    _eq_comment = """
    Equation comes from
    Pos = (p, q)
    TL -> Pos
    TL ---dc--- TR
    |
    |
    |dr   .Pos

    #1 dist_TL = d_row + d_col
    #2 dist_TR = d_row + (width - d_col)
    #1 - #2:
    dist_TL - dist_TR = d_row + d_col - (d_row + (width - d_col))
                      = 2d_col - width
               2d_col = dist_TL - dist_TR + width
                d_col = (d_TL - d_TR + width)/2
    from #1:    d_row = dist_TL - d_col

    So, if you known TL & distance from TL to known point in 2D plane
    Then we can identify all points
    """

    # identify TL position
    {known_row, known_col} = hd(pinpoint_pos)
    d_col_1 = div(dist_tl[1] - dist_tr[1] + width, 2)
    d_row_1 = dist_tl[1] - d_col_1
    {tl_row, tl_col} = {known_row - d_row_1, known_col - d_col_1}

    # find target position as we know TL
    d_col_target = div(dist_tl[target_node] - dist_tr[target_node] + width, 2)
    d_row_target = dist_tl[target_node] - d_col_target

    [
      tl_row + d_row_target,
      tl_col + d_col_target
    ]
    |> Enum.join(",")
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
