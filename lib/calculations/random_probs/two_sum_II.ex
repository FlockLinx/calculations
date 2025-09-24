defmodule Calculations.RandomProbs.TwoSumII do
  # deal with two pointers
  # check sum len 10^4  target 10^2
  # just beacause its sorted
  # if sum is grather than targed move R
  # if sum is lesser than target move L


  def solution(nums, target) do
    len = length(nums) - 1
    tup = List.to_tuple(nums)
    rec(tup, 0, len, target)
  end


  def rec(tup, left, right, target) when left >= right, do: []
  def rec(tup, left, right, target) do
    sum = elem(tup, left) + elem(tup,right)
    cond do
      sum == target -> 
          [left+1, right+1]
      sum > target -> rec(tup, left, right-1, target)
      sum < target -> rec(tup, left+1, right, target)
    end
  end
end
