defmodule Aoc.Y2026.D4 do
  import Aoc.Util

  @spec calculate(String.t()) :: pos_integer()
  @spec calculate(String.t(), pos_integer()) :: pos_integer()
  def calculate(code, size \\ 1)
  def calculate(code, size) when length(code) < size, do: raise("Impossible")

  def calculate(code, size) do
    is_current_size_valid =
      String.graphemes(code)
      |> Stream.chunk_every(size, size, Stream.cycle(["?"]))
      |> Stream.zip()
      |> Enum.all?(fn tup ->
        uniques = Tuple.to_list(tup)
          |> Enum.uniq()

        case length(uniques) do
          1 -> true
          2 -> "?" in uniques
          _ -> false
        end
      end)

    if is_current_size_valid, do: size, else: calculate(code, size + 1)
  end

  @spec part1(String.t()) :: any()
  def part1(input) do
    parse_input(input)
    |> Enum.sum_by(&calculate/1)
  end

  @spec part2(String.t()) :: any()
  def part2(input) do
    parse_input(input)
    |> Enum.join()
    |> calculate()
  end

  @spec parse_input(String.t()) :: list(String.t())
  def parse_input(input) do
    parse_lines(input)
    |> Enum.map(&String.trim/1)
  end
end
