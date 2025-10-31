defmodule MiniCalculator do
  def calculate({:add, a, b}), do: a + b
  def calculate({:sub, a, b}), do: a - b
  def calculate({:mul, a, b}), do: a * b
  def calculate({:div, _, 0}), do: "Can't do a div by 0"
  def calculate({:div, a, b}), do: a / b
  def calculate({:pow, a, b}), do: :math.pow(a, b)
  def calculate({:sqrt, a}), do: :math.sqrt(a)
end
