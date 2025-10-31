defmodule MiniCalculatorTest do
  use ExUnit.Case
  doctest MiniCalculator

  test "greets the world" do
    assert MiniCalculator.hello() == :world
  end
end
