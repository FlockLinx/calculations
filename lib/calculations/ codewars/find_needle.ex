defmodule Calculations.Codewars.FindNeedle do
  def find_needle(haystack) do
    rec(haystack, 0)
  end

  def rec([], needle_pos), do: needle_pos
  def rec([h|t], needle_pos) when h == "needle", do: needle_pos
  def rec([h|t], needle_pos), do: rec(t, needle_pos + 1)
end
