node_map = Hash.new { |h, k| h[k] = Set.new }
File.readlines(File.join(File.dirname(__FILE__), 'input.txt'))
    .each do
  nodes = it.scan(/\d+/).map(&:to_i)
  node_map[nodes[0]].merge(nodes[1..])
  nodes[1..].each { |node| node_map[node].add(nodes[0]) }
end

loop do
  break if node_map.size <= 1

  # 2-3 is outer layer
  outer_nodes = node_map.select { |_, adj| adj.size < 4 }.keys

  # delete outer layer
  outer_nodes.each do |node|
    node_map[node].each { node_map[it].delete(node) }
    node_map.delete(node)
  end
end
