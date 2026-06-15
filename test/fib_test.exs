defmodule FibTest do
  use ExUnit.Case, async: true
  doctest Fib

  test "Fib.fibonacci(0) -> []" do
    assert Fib.fibonacci(0) == []
  end

  test "Fib.fibonacci(-1) -> raise ArithmeticError" do
    assert_raise ArithmeticError, fn ->
      Fib.fibonacci(-1)
    end
  end

  test "Fib.fibonacci(8) -> [0, 1, 2, 3, 5, 8, 13, 21]" do
    assert Fib.fibonacci(8) == [0, 1, 1, 2, 3, 5, 8, 13]
  end
end
