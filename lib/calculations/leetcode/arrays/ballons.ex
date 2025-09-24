defmodule Calculations.Leetcode.Arrays.Ballons do
  def max_number_of_ballons(text) do
    map = String.graphemes("balloon")
    check_list = map_text(text)
    proof = map_text("balloon")
    
    result = filter_ballons(map, check_list)
    if result == %{} do
      0
    else
      result |> min_ball(proof)
    end
  end

  def min_ball(result, proof) do
   {acc, _} = Enum.reduce_while(result, {1, 1}, fn {k, _v}, {acc, aux} -> 
      if div(result[k], proof[k]) == proof[k] * aux do
        {:halt, {acc, aux}}
      else
        {:cont, {acc+1, aux+1}}
      end
    end)

    acc
  end
  def min_ball(%{}, _proof), do: 0

  def filter_ballons(map, check_list) do
    map
    |> Enum.reduce(%{}, fn x, acc -> 
      if check_list[x] == nil do
        %{}
      else
        Map.put(acc, x, check_list[x])
      end
    end)
  end


  def map_text(text) do
    text
    |> String.graphemes()
    |> Enum.reduce(%{}, fn x, acc -> 
      if acc[x] == nil do
        Map.put(acc, x, 1)
      else
        Map.put(acc, x, acc[x]+1)
      end
    end)
  end
end
