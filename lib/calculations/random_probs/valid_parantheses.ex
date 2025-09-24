defmodule Calculations.RandomProbs.ValidParentheses do
  def solution(string) do
    slist = String.graphemes(string)
    [root| t] = slist 
    
    rec([], slist)
  end

  def rec([], [h|t]), do: rec([h], t)
  def rec([], []), do: true
  def rec([ha|ta], [h | t]) do
    cond do
      ha == "(" && h == ")" -> rec(ta, t)
      ha == "[" && h == "]" -> rec(ta, t)
      ha == "{" && h == "}" -> rec(ta, t)
      true -> rec([h,ha|ta], t)
    end
  end
  def rec(list, []), do: false
  def rec([], list), do: false
end


