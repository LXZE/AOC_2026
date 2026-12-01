defmodule Aoc.Y2026.D1 do
  import Aoc.Util

  @spec count_input(String.t()) :: %{integer() => pos_integer()}
  def count_input(input) do
    parse_input(input)
    |> Enum.reduce(%{}, fn e, acc ->
      Map.update(acc, String.to_integer(e), 1, & &1+1)
    end)
  end

  @spec prod_3([{integer(), pos_integer()}]) :: integer()
  def prod_3(map) do
    map
    |> Enum.take(3)
    |> Enum.map(& elem(&1, 0))
    |> Enum.product()
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    count_input(input)
    |> Enum.sort_by(& elem(&1, 1), :desc)
    |> prod_3()
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    count_input(input)
    |> Enum.sort_by(& elem(&1, 1), :asc)
    |> prod_3()
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
