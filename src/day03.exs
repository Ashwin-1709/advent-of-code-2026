defmodule Grid do
  defstruct x: -1, y: -1
end

defmodule Main do
  def get_trees(file_name) do
    file_name
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Enum.reduce({0, 0, %{}}, fn row, {cur_row, _, tree_map} ->
      new_max_col = String.length(row)

      {updated_tree_map, _} =
        row
        |> String.graphemes()
        |> Enum.reduce({tree_map, 0}, fn char, {pos, m} ->
          new_pos =
            if char == "#" do
              Map.put(pos, %Grid{x: cur_row, y: m}, 1)
            else
              pos
            end

          {new_pos, m + 1}
        end)

      {cur_row + 1, new_max_col, updated_tree_map}
    end)
  end

  def is_tree(x, y, trees) do
    Map.has_key?(trees, %Grid{x: x, y: y})
  end

  def is_square(size, x, y, trees) do
    is_tree(x, y + size, trees) and
      is_tree(x + size, y, trees) and
      is_tree(x + size, y + size, trees)
  end

  def count_squares_unrotated(file_name) do
    {n, m, trees} = get_trees(file_name)

    count =
      trees
      |> Map.keys()
      |> Enum.reduce(0, fn tree, square_cnt ->
        extra =
          Enum.reduce(1..max(n, m), 0, fn i, acc ->
            if is_square(i, tree.x, tree.y, trees) do
              acc + 1
            else
              acc
            end
          end)

        square_cnt + extra
      end)

    count
  end

  def can_form_diagonal(x1, y1, x2, y2, trees) do
    sum_x = x1 + x2
    sum_y = y1 + y2
    diff_x = x1 - x2
    diff_y = y1 - y2

    if rem(sum_x - diff_y, 2) == 0 and rem(sum_y + diff_x, 2) == 0 do
      bx = div(sum_x - diff_y, 2)
      by = div(sum_y + diff_x, 2)
      dx = div(sum_x + diff_y, 2)
      dy = div(sum_y - diff_x, 2)

      is_tree(bx, by, trees) and is_tree(dx, dy, trees)
    else
      false
    end
  end

  def count_squares_rotated(file_name) do
    {n, m, trees} = get_trees(file_name)

    count =
      trees
      |> Map.keys()
      |> Enum.reduce(0, fn lhs_tree, square_cnt ->
        extra =
          trees
          |> Map.keys()
          |> Enum.reduce(0, fn rhs_tree, acc ->
            if lhs_tree != rhs_tree and
                 can_form_diagonal(lhs_tree.x, lhs_tree.y, rhs_tree.x, rhs_tree.y, trees) do
              acc + 1
            else
              acc
            end
          end)

        square_cnt + extra
      end)

    div(count, 4)
  end
end

IO.inspect(Main.count_squares_unrotated("input.txt"))
IO.inspect(Main.count_squares_rotated("input.txt"))
