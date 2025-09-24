defmodule Calculations.Leetcode.Arrays.MergeStringAlternatly do
  # T: O(n) S: O(1)
  def solution(word1, word2) do
    l1 = String.graphemes(word1)
    l2 = String.graphemes(word2)
    
    iterate(l1, l2, []) |> to_string()
  end

  def iterate([h1|t1], [h2|t2], acc) do 
    iterate(t1,t2, acc ++ [h1] ++ [h2])
  end
  def iterate([], list, acc), do: acc ++ list
  def iterate(list, [], acc), do: acc ++ list
  def iterate([], [], acc), do: acc
end
