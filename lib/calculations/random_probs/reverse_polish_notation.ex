defmodule Calcuations.RandomProbs.ReversePolishNotation do
  def solution(list) do
    rec(list, [])
  end

  def rec([], [result]), do: result

  def rec([h | t], stack) do
    if Regex.match?(~r/^[+\-*\/]$/, h) do
      [b, a | rest] = stack  
      result = 
        case h do
          "+" -> a + b
          "-" -> a - b
          "*" -> a * b
          "/" -> div(a, b)
        end
      rec(t, [result | rest])
    else
      rec(t, [String.to_integer(h) | stack])
    end
  end
end
