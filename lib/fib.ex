defmodule Fib do
  @moduledoc """
  Вычисление ряда Фибоначчи рекурсивным способом
  """

  @doc """
  Вход вычислений ряда Фибоначчи. Сложность О(n)
  """
  def fibonacci(n) when n >= 0 and is_integer(n) do
    fibonacci(0, 1, n, [])
  end

  def fibonacci(_, _, 0, acc), do: Enum.reverse(acc)

  def fibonacci(a, b, n, acc) do
    fibonacci(b, a + b, n - 1, [a | acc])
  end
end
