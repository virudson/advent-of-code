def operate(button, display)
  digits = display.to_i
  case button
  when /^\[(\d+)\]$/ then "#{"#{digits}#{$1}".to_i}"
  when /^\[\*(\d+)\]$/ then "#{digits * $1.to_i}"
  when /^\[\/(\d+)\]$/ then "#{digits / $1.to_i}"
  when /^\[(\d+)->(\d+)\]$/ then "#{display.gsub($1, $2).to_i}"
  when "[oct]" then digits.to_s(8)
  when "[bksp]" then "#{display[..-2].to_i}"
  end
end

input = File.read(File.join(File.dirname(__FILE__), 'input.txt')).strip.split(" ")
result = Set.new

1.upto(3) do |n|
  input.repeated_permutation(n).each do |buttons|
    display = "0"
    buttons.each { |button| display = operate(button, display) }
    result.add(display)
  end
end

result.sum(&:to_i)
