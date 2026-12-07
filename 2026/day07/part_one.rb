def locate(command)
  case command
  when /\A([A-Z]+) is at (-?\d+),(-?\d+)\z/ # XXX is at X,Y
    @world_map[$1] = [$2, $3].map(&:to_i)
  when /\A([A-Z]+) is between ([A-Z]+) and ([A-Z]+)\z/ # XXX is between B and C
    return unless @world_map[$2] && @world_map[$3]

    x1, y1 = @world_map[$2]
    x2, y2 = @world_map[$3]
    @world_map[$1] = [(x1 + x2) / 2, (y1 + y2) / 2]
  when /\A([A-Z]+) is ([+-]\d+),([+-]\d+) from ([A-Z]+)\z/ # XXX is X, Y from YYY
    return unless @world_map[$4]
    x1, y1 = [$2, $3].map(&:to_i)
    x2, y2 = @world_map[$4]
    @world_map[$1] = [x1 + x2, y1 + y2]
  end
end

@input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map(&:strip)
@world_map = {}
until @world_map["SHOVEL"] || @input.empty?
  command = @input.shift
  @input << command unless locate(command)
end
puts @world_map["SHOVEL"].join(",")
