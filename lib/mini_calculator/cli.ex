defmodule MiniCalculator.Cli do
  def run do
    IO.puts("\nWelcome to Functional Calculator 🧠")
    IO.puts("Available operations: add | sub | mul | div | pow | sqrt\n")

    IO.gets("Choose operation (add, sub, mul, div, pow, sqrt): ")
    |> String.trim()
    |> to_atom()
    |> build_tuple()
    |> MiniCalculator.calculate()
    |> float_question()
    |> IO.inspect(label: "Result")
  end

  def float_question(num) do
    IO.puts("")

    choice =
      IO.gets(
        "What do you want to do with the float? (r = round, c = ceil, any other key = skip): "
      )
      |> String.trim()
      |> String.replace(~r/\"/, "")

    new_num =
      case choice do
        "r" ->
          result = Float.round(num) |> trunc()
          IO.puts("Rounded result: #{result}")
          result

        "c" ->
          result = Float.ceil(num) |> trunc()
          IO.puts("Ceiled result: #{result}")
          result

        _ ->
          IO.puts("No rounding selected — keeping value as is (#{num})")
          num
      end

    new_num
  end

  defp to_atom(op) do
    case op do
      "add" ->
        :add

      "sub" ->
        :sub

      "mul" ->
        :mul

      "div" ->
        :div

      "pow" ->
        :pow

      "sqrt" ->
        :sqrt

      _ ->
        IO.puts("⚠️ Unknown operation, defaulting to add.")
        :add
    end
  end

  def build_tuple(:sqrt) do
    a =
      IO.gets("Enter number: ")
      |> String.trim()
      |> parse_number()

    {:sqrt, a}
  end

  def build_tuple(op) do
    a =
      IO.gets("Enter your first Number:  ")
      |> String.trim()
      |> parse_number()

    b =
      IO.gets("Enter The Second Number:  ")
      |> String.trim()
      |> parse_number()

    {op, a, b}
  end

  defp parse_number(num) do
    case Float.parse(num) do
      {num, _} ->
        num

      :error ->
        IO.puts("⚠️ Invalid number, defaulting to 0")
        0
    end
  end
end
