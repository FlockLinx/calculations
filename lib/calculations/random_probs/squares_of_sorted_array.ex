defmodule Calculations.RandomProbs.SquaresOfSortedArray do
  # Classical two pointers prob
  # [-4,-1, 0, 3, 10]
  # [16,1,0,9,100]
  # greather values are always outsite end from right to left. thats the idea

  def solution(nums) do
    tup = List.to_tuple(nums)
    
    rec(tup, 0, tuple_size(tup)-1, [])
  end


  def rec(tup, left, right, acc) when left > right, do: acc
  def rec(tup, left, right, acc) when left == right, do: [squarer(elem(tup, left)) | acc]
  def rec(tup, left, right, acc) do
    if abs(elem(tup, left)) > abs(elem(tup, right)) do
      sl = squarer(elem(tup, left))
      rec(tup, left+1, right, [sl|acc])
    else
      sr = squarer(elem(tup, right))
      rec(tup, left, right-1, [sr|acc])
    end
  end

  def squarer(val) do
    abs(val) * abs(val)
  end
end
