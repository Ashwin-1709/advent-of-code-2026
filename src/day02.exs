defmodule Main do
  def solve(file_name) do
    pos_map =
      %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

    {total_dist, _final_pos} =
      file_name
      |> File.stream!()
      |> Enum.join()
      |> String.graphemes()
      |> Enum.reduce({0, 0}, fn char, {distance, cur_pos} ->
        nxt_pos = pos_map[char]

        new_distance =
          if cur_pos < nxt_pos do
            distance + (nxt_pos - cur_pos)
          else
            distance + (nxt_pos + 1) + (5 - cur_pos)
          end

        {new_distance, nxt_pos}
      end)

    total_dist
  end

  def furthest(file_name) do
    pos_map =
      %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

    freq =
      file_name
      |> File.stream!()
      |> Enum.join()
      |> String.graphemes()
      |> Enum.frequencies()

    {total_dist, _final_pos} =
      "rvbgyo"
      |> String.graphemes()
      |> Enum.reduce({0, 0}, fn char, {distance, cur_pos} ->
        count = Map.get(freq, char, 0)

        if count == 0 do
          {distance, cur_pos}
        else
          nxt_pos = pos_map[char]

          nxt_dis =
            if cur_pos < nxt_pos do
              distance + (nxt_pos - cur_pos) + (count - 1) * 6
            else
              distance + (nxt_pos + 1) + (5 - cur_pos) + (count - 1) * 6
            end

          {nxt_dis, nxt_pos}
        end
      end)

    total_dist
  end
end

IO.puts(Main.solve("input.txt"))
IO.puts(Main.furthest("input.txt"))
