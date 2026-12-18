defmodule Main do
  def solve(file_name) do
    frequencies =
      file_name
      |> File.stream!()
      |> Stream.map(fn x -> String.trim(x) end)
      |> Stream.map(fn x -> String.to_integer(x) end)
      |> Enum.frequencies()

    top_3 =
      frequencies
      |> Enum.sort_by(fn {_num, count} -> count end, :desc)
      |> Enum.take(3)
      |> Enum.reduce(1, fn {num, _count}, score -> score * num end)

    last_3 =
      frequencies
      |> Enum.sort_by(fn {_num, count} -> count end, :asc)
      |> Enum.take(3)
      |> Enum.reduce(1, fn {num, _count}, score -> score * num end)

    {top_3, last_3}
  end
end

IO.inspect(Main.solve("input.txt"))
