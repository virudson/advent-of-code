input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map(&:to_i)
input.tally
     .sort_by { |(_, v)| v }
     .map(&:first)
     .first(3)
     .inject(:*)
