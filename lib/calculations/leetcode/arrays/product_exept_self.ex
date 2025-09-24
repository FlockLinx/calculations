defmodule Calculations.Leetcode.Arrays.ProductExeptSelf do  
  def product_except_self([]), do: []
  def product_except_self(nums) do
    nlen = length(nums)
    nums
    |> solution(nlen-1, 0, [])
    |> reverse([])
  end

  #  def solution([], _list_len, _idx_count, acc), do: acc
  def solution(nums, list_len, idx_count, acc) when idx_count <= list_len do
    {_, poped_list} = List.pop_at(nums, idx_count)
    aq = [multiplier(poped_list, 1)| acc]
    solution(nums, list_len, idx_count+1, aq)
  end

  def solution(_nums, _list_len, _idx_count, acc), do: acc

#def solution(nums, list_len, idx_count, acc) do
#   {_, poped_list} = List.pop_at(nums, idx_count)
#   aq = [multiplier(poped_list, 1)| acc]
#   if idx_count < list_len do
#     solution(nums, list_len, idx_count+1, aq)
#   else
#     solution([], list_len, idx_count, aq)
#   end
# end

  def reverse([], acc), do: acc
  def reverse([h|t], acc), do: reverse(t, [h|acc])

  def multiplier([], acc), do: acc
  def multiplier([h|t], acc), do: multiplier(t, acc * h)
end




# nums = [1,2,3,4]
# output = [24,12,8,6]
# without division operation
# must run on O(n)
# how can I use two pointers in elixir? its possible?
# what about List.pop_at?
# iterate with Reduce and pop at to take the product? but its O(n^2)

