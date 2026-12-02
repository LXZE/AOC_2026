defmodule Aoc.Y2026.D2 do
  import Aoc.Util

  @waypoints String.graphemes("roygbv")

  @type distance_map :: %{{String.t(), String.t()} => pos_integer()}
  @spec gen_map() :: distance_map()
  def gen_map() do
    @waypoints
    |> Enum.with_index()
    |> Enum.flat_map(fn {char, idx} ->
      Stream.cycle(@waypoints)
      |> Enum.take(6 + idx + 1)
      |> Enum.take(-6)
      |> Enum.with_index(1)
      |> Enum.map(fn {target, num} ->
        {{char, target}, num}
      end)
    end)
    |> Map.new()
  end

  @type lookup_map :: %{String.t() => [String.t()]}
  @spec gen_key_lookup_map() :: lookup_map()
  def gen_key_lookup_map() do
    @waypoints
    |> Enum.with_index()
    |> Enum.map(fn {char, idx} ->
      {
        char,
        Stream.cycle(@waypoints)
        |> Enum.take(6 + idx + 1)
        |> Enum.take(-6)
        |> Enum.reverse()
      }
    end)
    |> Map.new()
  end

  @spec calculate(String.t(), distance_map()) :: number()
  def calculate(code, map) do
    ("r" <> code)
    |> String.graphemes()
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.sum_by(fn [a, b] -> map[{a, b}] end)
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    [code] = parse_input(input)
    calculate(code, gen_map())
  end

  @spec construct(String.t(), %{String.t() => [String.t()]}, lookup_map()) :: [{String.t(), pos_integer()}]
  def construct(current, bag, map) do
    candidate_key = Enum.find(map[current], & Map.has_key?(bag, &1))

    if candidate_key == nil do
      []
    else
      {result, new_bag} = Map.pop!(bag, candidate_key)
      [{candidate_key, result}] ++ construct(candidate_key, new_bag, map)
    end
  end

  @spec rearrange(String.t()) :: String.t()
  def rearrange(code) do
    target_map = gen_key_lookup_map()

    bag =
      code
      |> String.graphemes()
      |> Enum.reduce(%{}, fn char, acc ->
        Map.update(acc, char, 1, &(&1 + 1))
      end)

    construct("r", bag, target_map)
    |> Enum.map(fn {char, size} ->
      String.duplicate(char, size)
    end)
    |> Enum.join()
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    [code] = parse_input(input)

    rearrange(code)
    |> calculate(gen_map())
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
