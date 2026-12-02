input = File.read(File.join(File.dirname(__FILE__), 'input.txt')).strip
@waypoint = "roygbv"

# create a map for distance
def distance_map
  return @distance_map if defined? @distance_map

  @distance_map ||= @waypoint.chars.each_with_object({}).with_index do |(char, obj), i|
    (1..6).each do |step|
      target = @waypoint[(i + step) % @waypoint.size]
      obj["#{char}#{target}"] = step
    end
  end
end

def farthest_to(char, keys = [])
  to_find = keys.map { "#{char}#{it}" }
  distance_map.slice(*to_find).max_by { |_, v| v }.first[-1]
end

def find_longest_distance(program)
  current = "r"
  distances = program.chars.tally
  uniq_program = distances.keys
  total_distance = @waypoint.size * (distances[current] || 0)

  loop do
    # remove current from next target list
    uniq_program.delete(current)

    break if uniq_program.empty?

    # cal next target distance
    target = farthest_to(current, uniq_program)
    total_distance += distance_map["#{current}#{target}"]

    # move current position
    current = target

    # cal the distance
    total_distance += @waypoint.size * (distances[current] - 1) if distances[current]
  end

  total_distance
end

find_longest_distance(input)
