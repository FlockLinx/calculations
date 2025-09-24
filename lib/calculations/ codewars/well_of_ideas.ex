defmodule Calculations.Codewars.WellOfIdeas do
  def well(x) do
    result = rec(x, 0)
    cond do
      result < 1 -> "Fail!"
      result <= 2 -> "Publish!"
      true -> "I smell a series!"
    end
  end

  def rec([], glist), do: glist
  def rec([h|t], glist) when h == "good", do: rec(t, glist+1)
  def rec([h|t], glist), do: rec(t, glist)
end
