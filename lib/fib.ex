defmodule Fib do
  @moduledoc """
  Вычисление ряда Фибоначчи рекурсивным способом

  ### Example

    iex> Fib.fibonacci(5)
    iex> [0, 1, 1, 2, 3]
  """

  @doc """
  Вход вычислений ряда Фибоначчи. Сложность О(n)
  """
  @spec fibonacci(integer()) :: list()
  def fibonacci(n) when n >= 0 and is_integer(n) do
    fibonacci(0, 1, n, [])
  end

  def fibonacci(n) do
    raise ArithmeticError, "Use positive integer, get: #{n}"
  end

  defp fibonacci(_, _, 0, acc), do: Enum.reverse(acc)

  defp fibonacci(a, b, n, acc) do
    fibonacci(b, a + b, n - 1, [a | acc])
  end
end
