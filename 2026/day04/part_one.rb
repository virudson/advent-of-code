input = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map(&:strip)

def repeat?(barcode, size)
  # ensure equal slice
  str = if (barcode.size % size).positive?
          "#{barcode}#{'?' * (size - (barcode.size % size))}"
        else
          barcode
        end
  # '1231231' -> '1231231??' -> [123], [123], [1??] -> [111], [22?], [33?]
  str.chars
     .each_slice(size).to_a
     .transpose
     .all? do |code|
    code.uniq.count { it != '?' } < 2
  end
end

def instruction_count(barcode)
  codes = barcode.chars
  return 1 if codes.uniq.count { it != '?' } < 2

  2.upto(barcode.size) do |n|
    return n if repeat?(barcode, n)
  end
end

input.sum { instruction_count(it) }
