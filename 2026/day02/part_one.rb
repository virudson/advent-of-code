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

def find_distance(program)
  start = "r"
  program.chars.sum do |target|
    distance = distance_map["#{start}#{target}"]
    start = target
    distance
  end
end

find_distance(input)
