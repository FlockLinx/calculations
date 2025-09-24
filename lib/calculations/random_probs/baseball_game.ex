defmodule Calculations.RandomProbs.BaseballGame do
  def solution(operations) do
    rec(operations, []) |> result(0)
  end

  def rec([], result), do: result
  def rec([h|t], result) do
    cond do
      h == "D" ->
        [hr| _t] = result
           rec(t, [ 2 * bchecker(hr) | result]) 
          h == "C" -> 
            [_| tr] = result
            rec(t, tr)
      h == "+" ->
            [h,n| _t] = result
            res = bchecker(h) + bchecker(n)
            rec(t, [res | result])
      true -> rec(t, [h | result])
    end
  end

  def result([], acc), do: acc
  def result([h|t], acc) do
    acc = bchecker(h) + acc
    result(t, acc)
  end

  def bchecker(val) do
    if is_binary(val) do
      String.to_integer(val)
    else
      val
    end
  end
end
