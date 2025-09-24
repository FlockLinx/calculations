defmodule Calculations.Leetcode.Arrays.LongestCommonPrefix do
  # calculate throught iteration of list itens
  # and Return the longest prefix.
  # Can solve with recursion? maybe.
  # stop recursion when find different letter
  # List? must eterate over each item?

  # ["flower", "flight", "flow"]
  # take h and 'save' the first letter and then compare with new h first letter
<<<<<<< HEAD
  def solution(list) do
    [root | t] = list
    first = String.graphemes(root)

    pre(t, first)
  end
  require IEx
  
  def pre(t, first) do
    Enum.reduce(t, first, fn word, acc ->
      word_l = String.graphemes(word)
      acc = prex(acc, word_l, [])
    end)
  end

  def prex([], list, acc), do: acc
  def prex(list, [], acc), do: acc
  def prex([hw | tw], [hf| tf], acc) do
    if hw == hf do
      prex(tw, tf, [hw|acc])
=======
  def solution([root | tail]) do
    first = String.graphemes(root)

    Enum.reduce(tail, first, fn word, acc ->
      word_graphemes = String.graphemes(word)
      prex(acc, word_graphemes, []) |> Enum.reverse()
    end)
    |> Enum.join()
  end

  def prex([], _list, acc), do: acc
  def prex(_list, [], acc), do: acc

  def prex([hw | tw], [hf | tf], acc) do
    if hw == hf do
      prex(tw, tf, [hw | acc])
>>>>>>> 81e979f09c2b45e9c692199af6d1639db6bf4c51
    else
      acc
    end
  end
end
