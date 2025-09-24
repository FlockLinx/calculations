# given list return the number closest to zero
# list = [1,2,3,4,5] closest to zero is 1
# entry is 10^-5 to 10^5 -> tail recursion cant be an option?
# even with TCO tail call optmization? -> must check
# Iterate over, with Enum.reduce its a good option
# must use acc, (reduce) to keep closest to zero

defmodule Calculations.Leetcode.Arrays.ClosestToZeroV2 do
  def solution(list) do
    [h|t] = list
    iterate_over(t, h)
  end

  # acc can be the closest value keeper
  # to remove draw use abs 
  def iterate_over([], acc), do: acc
  def iterate_over([h|t], acc) when abs(h) < abs(acc), do: iterate_over(t, h)
  def iterate_over([h|t], acc) when abs(h) > abs(acc), do: iterate_over(t, acc)
  def iterate_over([h|t], acc) when abs(h) == abs(acc) do
    if h > 0 do
      iterate_over(t, h)
    else
      iterate_over(t, acc)
    end
  end
end
