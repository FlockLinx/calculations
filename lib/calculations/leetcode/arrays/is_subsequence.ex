# s = ["a", "z", "a"]
# t = ["a", "b", "z", "b", "a"]
# can I solve using simple recursion
# I dont need to care about indexes
# maps dont work here because we have duplicates
# must return true if find subseq
# if s > t false
# if s == t true
# base case s == []  
defmodule Calculations.Leetcode.Arrays.IsSubsequence do
  def solution("", t), do: true
  def solution(t,t), do: true
  def solution(s, t) do
    ls = String.graphemes(s)
    lt = String.graphemes(t)


    check_sub(ls, lt, 0)
  end


  def check_sub([], _t2, acc) when acc > 0,  do: true
  def check_sub(t1, [], _acc), do: false
  def check_sub([], _t2, acc) when acc == 0, do: false
  def check_sub([h1 | t1], [h2|t2], acc) do
    if h1 == h2 do
      check_sub(t1, t2, acc + 1)
    else
      check_sub([h1|t1], t2, acc)
    end
  end
end
