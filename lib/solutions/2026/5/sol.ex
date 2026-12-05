defmodule Aoc.Y2026.D5 do
  import Aoc.Util

  @spec combi(list(), list()) :: list(list)
  def combi(_, state) when length(state) == 3, do: []

  def combi(choices, state) do
    Enum.flat_map(choices, fn elem ->
      new_state = state ++ [elem]
      [new_state] ++ combi(choices, new_state)
    end)
  end

  @spec exec(integer(), String.t()) :: integer()
  def exec(state, "oct"), do: Integer.to_string(state, 8) |> String.to_integer()
  def exec(state, "bksp"), do: Integer.floor_div(state, 10)

  def exec(state, op) do
    [_ | vals] = Regex.run(~r/(\d)?([\*\/]|->)?(\d)/, op)

    case {state, vals} do
      {0, ["", "", v]} ->
        String.to_integer(v)

      {_, ["", "", v]} ->
        state * 10 + String.to_integer(v)

      {_, ["", "*", v]} ->
        state * String.to_integer(v)

      {_, ["", "/", v]} ->
        Integer.floor_div(state, String.to_integer(v))

      {_, [a, "->", b]} ->
        [va, vb] = Enum.map([a, b], &String.to_integer/1)

        Integer.digits(state)
        |> Enum.map(fn digit -> if(digit == va, do: vb, else: digit) end)
        |> Integer.undigits()
    end
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    all_btns =
      parse_input(input)
      |> hd()
      |> String.split()
      |> Enum.map(&String.slice(&1, 1..-2//1))

    starters =
      Enum.filter(all_btns, fn op ->
        String.length(op) == 1 or String.contains?(op, "0->")
      end)

    Enum.flat_map(starters, &[[&1] | combi(all_btns, [&1])])
    |> Enum.reduce(MapSet.new(), fn ops, acc ->
      res = Enum.reduce(ops, 0, &exec(&2, &1))
      MapSet.put(acc, res)
    end)
    |> Enum.sum()
  end

  @spec bfs([String.t()], MapSet.t(integer())) :: MapSet.t(integer())
  def bfs(choices, set) do
    {is_update, new_set} =
      Enum.reduce(choices, {false, set}, fn btn, {flag, acc_set} ->
        result_set =
          Enum.map(acc_set, fn state -> exec(state, btn) end)
          |> Enum.reject(fn result ->
            result <= 0 or result >= 10000 or MapSet.member?(acc_set, result)
          end)
          |> MapSet.new()

        {
          if(MapSet.size(result_set) != 0, do: true, else: flag),
          MapSet.union(acc_set, result_set)
        }
      end)

    if is_update, do: bfs(choices, new_set), else: new_set
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    parse_input(input)
    |> hd()
    |> String.split()
    |> Enum.map(&String.slice(&1, 1..-2//1))
    |> bfs(MapSet.new([0]))
    |> Enum.sum()
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
