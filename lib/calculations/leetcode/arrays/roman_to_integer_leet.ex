defmodule Calculations.Leetcode.Arrays.RomanToIntegerLeet do
  # need a map translate for values
  # can be recursive
  # x < y subtract if not sum x+y
  # length < 15
  # valid roman number


  def solution(string) do
    values = String.graphemes(string)
    transform(values, 0)
  end
  
  def transform([], acc), do: acc
  def transform([h,n|t], acc) do
    if(roman_map(h) <  roman_map(n)) do
      transform([n|t], acc -  roman_map(h)) 
    else
      transform([n|t], acc +  roman_map(h))
    end
  end

  def transform([n], acc), do: acc + roman_map(n)

  def roman_map(value) do
    %{"I" => 1, "V" => 5, "X" => 10, "L" => 50,
    "C" => 100, "D" => 500, "M" => 1000}[value]
  end
end
