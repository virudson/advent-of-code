input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map { it.split(": ").last.strip }
seed, start_at, length = input[0], input[1].to_i, input[2].to_i
start_at += 100_000_000_000_000

def char_at(idx, seed)
  seed_size = seed.size

  while idx >= seed_size
    # N time that generate password
    n = Integer.sqrt(2 * (idx + 1 - seed_size))
    n += 1 while seed_size + (n * (n + 1)) / 2 <= idx

    # seed size at N-1
    prev_size = seed_size + ((n - 1) * n) / 2

    # get diff between target idx and seed size N-1
    offset = idx - prev_size
    idx = (2 * n - 2) - offset
  end

  seed[idx]
end

password = ((start_at - 1)..(start_at + length - 2)).map { |i| char_at(i, seed) }.join

puts password
