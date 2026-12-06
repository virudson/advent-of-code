@x1, @y1 = [47, 30] # start of 1
@x2, @y2 = [29, 59] # start of 2
@x3, @y3 = [56, 35] # start of 3

@node_map = Hash.new { |h, k| h[k] = Set.new }
File.readlines(File.join(File.dirname(__FILE__), 'input.txt'))
    .each do
  nodes = it.scan(/\d+/).map(&:to_i)
  @node_map[nodes[0]].merge(nodes[1..])
  nodes[1..].each { |node| @node_map[node].add(nodes[0]) }
end
@grid_size = Integer.sqrt(@node_map.size)

# fill in to right until full
def build_row(current, prev_row = nil)
  row = []

  @grid_size.times do |col|
    row << current
    @used_nodes.add(current)
    next_col = col + 1
    current = if prev_row
                @node_map[current].find do |id|
                  !@used_nodes.include?(id) && @node_map[id].include?(prev_row[next_col])
                end
              else
                @node_map[current].find do |id|
                  @node_map[id].size < 4 && !@used_nodes.include?(id)
                end
              end
  end

  row
end

def aligned?(grid)
  # locate 1 2 3 2026
  pos = {}
  grid.each_with_index do |row, r|
    row.each_with_index { |id, c| pos[id] = [r, c] if [1, 2, 3, 2026].include?(id) }
  end

  r1, c1 = pos[1]
  r2, c2 = pos[2]
  r3, c3 = pos[3]

  result = (c2 - c1 == @x2 - @x1) &&
           (r2 - r1 == @y2 - @y1) &&
           (c3 - c1 == @x3 - @x1) &&
           (r3 - r1 == @y3 - @y1)
  return false unless result

  r2026, c2026 = pos[2026]
  puts "2026: #{@x1 + (c2026 - c1)},#{@y1 + (r2026 - r1)}"
  true
end

grid = []
@used_nodes = Set.new
start_id = @node_map.select { |_, adj| adj.size == 2 }.keys.first
row = nil
@grid_size.times do |r_idx|
  row = build_row(start_id, row)
  grid << row
  start_id = @node_map[start_id].find { |id| !@used_nodes.include?(id) }
end

is_aligned = false
2.times do
  break if is_aligned

  4.times do
    break if is_aligned

    is_aligned = aligned?(grid)
    grid = grid.transpose.map(&:reverse)
  end

  is_aligned = aligned?(grid)
  grid = grid.map(&:reverse)
end
