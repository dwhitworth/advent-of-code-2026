values = File.readlines(File.join(__dir__, 'input.txt')).map { |line| line.strip.to_i }

p values
