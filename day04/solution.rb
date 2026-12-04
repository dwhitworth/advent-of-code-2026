def valid_period?(barcode, period)
  buckets = Array.new(period) { [] }

  barcode.chars.each_with_index do |char, index|
    next if char == "?"

    bucket_index = index % period
    buckets[bucket_index] << char
  end

  buckets.each do |colors|
    return false if colors.uniq.length > 1
  end

  true
end

def min_instructions(barcode)
  (1..barcode.length).each do |period|
    return period if valid_period?(barcode, period)
  end
end

total_instructions = 0

File.foreach("input.txt") do |line|
  barcode = line.strip
  next if barcode.empty?

  total_instructions += min_instructions(barcode)
end

puts total_instructions

#PART B

lines = File.readlines("input.txt", chomp: true)
big_barcode = lines.join

try_this = min_instructions(big_barcode)

puts try_this