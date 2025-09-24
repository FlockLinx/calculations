defmodule Calculations.Codewars.PipeProblem do
  def fix_pipe(pipes) do
   [min|t] = list = qsort(pipes)
   [max|t] = list |> Enum.reverse(list)
  
    Enum.reduce(min..max, [], fn x, acc -> [x|acc] end) |> Enum.reverse() 
  end

  def qsort([]), do: []
  def qsort([h|t]) do
    left = Enum.filter(t, fn x -> x < h end)
    right = Enum.filter(t, fn y -> y > h end)

    qsort(left) ++ [h] ++ qsort(right)
  end
 end
