DELTA = { U: [-1, 0], D: [1, 0], L: [0, -1], R: [0, 1] }
@regions = File.read(File.join(File.dirname(__FILE__), 'input.txt'))
               .split("\n\n")
               .map { it.split("\n").map(&:chars) }
               .each_with_object([]) do |region, array|
  map ||= { region:, robots: [], rows: region.size, cols: region[0].size }
  region.each_with_index do |line, row|
    line.each_with_index do |node, col|
      map[:robots] << [row, col] if node == '@'
    end
  end
  array << map
end

def walk(region_idx, current, used_node = Set.new)
  @regions[region_idx] => { region:, rows:, cols: }
  r, c = current
  used_node = used_node.dup.add(current)

  # get walkable nodes
  next_nodes = [:U, :D, :L, :R].each_with_object([]) do |direction, ary|
    dr, dc = DELTA[direction]
    next_r = r + dr
    next_c = c + dc
    is_overflow = next_r < 0 || next_c < 0 || next_r >= rows || next_c >= cols
    next if is_overflow

    next_node = region[next_r][next_c]
    return used_node.size if next_node == 'S'
    next if next_node == '#' || used_node.include?([next_r, next_c])

    ary << [next_r, next_c]
  end

  return Float::INFINITY if next_nodes.empty?

  next_nodes.map { |coordinate| walk(region_idx, coordinate, used_node) }.min
end

result = @regions.map.with_index do |data, idx|
  data[:robots].sum { |robot| walk(idx, robot) }
end
result.reduce(:*)
