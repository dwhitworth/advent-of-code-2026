values = File.readlines(File.join(__dir__, 'input.csv')).map { |line| line.strip.to_i }

count = Hash.new(0)

values.each do |value|
    count[value] += 1
end

sorted = count.sort_by { |k, v| v }.to_h

puts sorted

