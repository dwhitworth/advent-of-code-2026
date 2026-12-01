values = File.readlines(File.join(__dir__, 'input.txt')).map { |line| line.strip.to_i }

by_count = values.tally.sort_by { |value, count| count }.map(&:first)

p [by_count.last(3).inject(:*), by_count.first(3).inject(:*)]
