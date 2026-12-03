input = File.read(File.join(File.dirname(__FILE__), 'input.txt'))
            .split("\n")
            .map(&:chars)
@block_height = input.size
@block_width = input.first.size
@block_map = input.each_with_object(Set.new).with_index do |(row, map), r_idx|
  row.each_with_index do |col, c_idx|
    map.add([r_idx, c_idx]) if col == '#'
  end
end

def find_square(at)
  row, col = at
  # at out of bound
  return 0 if row >= (@block_height - 1) || col >= (@block_width - 1)

  max_height = (@block_height - 1) - row
  max_width = (@block_width - 1) - col
  max_size = [max_width, max_height].min # min is 1

  (1..max_size).count do |size|
    corners = [row, row + size].product([col, col + size]).drop(1) # เช็กแค่ 3 มุมที่เหลือ
    corners.all? { @block_map.include?(it) }
  end
end

@block_map.sum { find_square(it) }
