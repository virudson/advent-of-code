def process?(condition)
  return true if condition.nil?

  case condition
  when /acc < (-?[0-9]+)/
    @acc < $1.to_i
  when /acc > (-?[0-9]+)/
    @acc > $1.to_i
  else
    false
  end
end

def resolve(instruction, condition = nil)
  return @acc unless process?(condition)

  case instruction
  when /acc = acc \+ (-?[0-9]+)/
    @acc + $1.to_i
  when /acc = (-?[0-9]+) \- acc/
    $1.to_i - @acc
  else
    @acc
  end
end

input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt'))
            .map { it.strip.split("\sif\s") }
@acc = 2026
input.each { |line| @acc = resolve(*line) }
puts @acc
