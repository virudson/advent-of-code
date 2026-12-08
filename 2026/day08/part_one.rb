input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map { it.split(": ").last.strip }
seed, start_at, length = input[0], input[1].to_i, input[2].to_i

counter = 1

while seed.size <= (start_at + length)
  str = seed[counter - 1, counter].reverse
  seed << str
  counter += 1
end

puts seed[start_at - 1, length]
