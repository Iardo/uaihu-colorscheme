# comment
defmodule Example.Greeter do
  @moduledoc """
  Module documentation.
  """
  use GenServer
  alias Example.{User, Account}
  import Enum, only: [map: 2]

  @max_count 10
  @type t :: %__MODULE__{name: String.t(), age: integer()}
  defstruct name: "", age: 0

  @doc "Greets a user."
  @spec greet(String.t()) :: String.t()
  def greet(name) when is_binary(name) do
    "Hello, #{name}! #{@max_count}"
  end

  defp square(value), do: value * value

  def process(items) do
    items
    |> Enum.filter(&(&1 > 1))
    |> Enum.map(fn item -> square(item) end)
    |> Enum.reduce(0, &+/2)
  end

  def run(input) do
    pattern = ~r/^[a-z]+$/i
    atoms = [:ok, :error, nil, true]
    map = %{key: 1, "other" => 2.5}
    char = ?a

    case input do
      {:ok, value} when value > 0 -> value
      {:error, _reason} -> nil
      _ -> :unknown
    end

    with {:ok, a} <- fetch(1),
         {:ok, b} <- fetch(2) do
      a + b
    else
      error -> error
    end
  rescue
    e in RuntimeError -> IO.puts(e.message)
  end
end
