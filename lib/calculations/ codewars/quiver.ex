defmodule Calculations.Codewars.Quiver do
  def any_arrows?(arrows) do
    rec(arrows, false)
  end


  def rec([], available), do: available
  def rec([h|t], available) do
    case %{"range" => _x} == h || %{"range" => _x, "damage" => "false"} == h  do
      true -> rec([], true)
      false -> rec(t, false)
    end
  end
end
