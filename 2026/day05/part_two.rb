def operate(button, display)
  digits = display.to_i
  result = case button
           when /^\[(\d+)\]$/ then "#{"#{digits}#{$1}".to_i}"
           when /^\[\*(\d+)\]$/ then "#{digits * $1.to_i}"
           when /^\[\/(\d+)\]$/ then "#{digits / $1.to_i}"
           when /^\[(\d+)->(\d+)\]$/ then "#{display.gsub($1, $2).to_i}"
           when "[oct]" then digits.to_s(8)
           when "[bksp]" then "#{display[..-2].to_i}"
           end
  result.size > 4 ? display : result
end

input = File.read(File.join(File.dirname(__FILE__), 'input.txt')).strip.split(" ")
queue = ["0"]
cache = Set.new(queue)

# Start with "0" (initial state) in the queue and cache
# 1. Pop the first state from the queue and try pressing every button
# 2. Check each result against the cache:
#    - New result: add to both cache and queue to explore further
#    - Already cached: ignore to avoid redundant work / infinite loops
# 3. Repeat until the queue is empty
loop do
  display = queue.shift # pop first element
  input.each do |button|
    new_display = operate(button, display)
    queue << new_display if cache.add?(new_display)
  end

  break if queue.empty?
end

cache.sum(&:to_i)
