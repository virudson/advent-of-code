def split_acc(acc_range, condition)
  return [acc_range, nil] if condition.nil?

  start_at, end_at = acc_range.begin, acc_range.end

  case condition
  when /acc < (-?[0-9]+)/
    limit = $1.to_i
    valid = start_at < limit ? (start_at..[end_at, limit - 1].min) : nil
    invalid = end_at >= limit ? ([start_at, limit].max..end_at) : nil
    [valid, invalid]
  when /acc > (-?[0-9]+)/
    limit = $1.to_i
    valid = end_at > limit ? ([start_at, limit + 1].max..end_at) : nil
    invalid = start_at <= limit ? (start_at..[end_at, limit].min) : nil
    [valid, invalid]
  end
end

def reverse_engineer(possible_acc, instruction, condition = nil)
  new_possible_acc = possible_acc.each_with_object([]) do |acc, new_acc|
    # valid condition case
    prev_acc = case instruction
               when /acc = acc \+ (-?[0-9]+)/
                 x = $1.to_i
                 (acc.begin - x)..(acc.end - x)
               when /acc = (-?[0-9]+) - acc/
                 x = $1.to_i
                 (x - acc.end)..(x - acc.begin)
               end
    valid, _ = split_acc(prev_acc, condition)
    new_acc << valid if valid

    # invalid condition case
    _, invalid = split_acc(acc, condition)
    new_acc << invalid if invalid
  end

  # merge range
  new_possible_acc.sort_by!(&:begin).each_with_object([]) do |range, merged|
    if merged.empty? || range.begin > merged.last.end + 1
      merged << range
    else
      merged[-1] = (merged.last.begin..[merged.last.end, range.end].max)
    end
  end
end

input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt'))
            .map { it.strip.split("\sif\s") }
            .reverse
possible = [2026..2026]
input.each do |line|
  possible = reverse_engineer(possible, *line)
end
puts possible.sum(&:size)
