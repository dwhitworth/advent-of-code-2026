ORDER = 'rvbgyo'

def calculate_distance(input)
  current_pos = 0
  total_distance = 0

  instructions = input.chars

  instructions.each do |color|
    target_pos = COLORS[color]
    diff = target_pos - current_pos
    step = diff % 6
    step = 6 if step.zero?

    total_distance += step
    current_pos = target_pos
  end

  total_distance
end

def calculate_max_distance(program)
  chars = program.chars
  sorted_chars = chars.sort_by do |c|
    ORDER.index(c)
  end
  sorted_program = sorted_chars.join

  calculate_distance(sorted_program)
end

raw_input = File.read('input.txt')
clean_input = raw_input.strip

puts calculate_distance(clean_input)
puts calculate_max_distance(clean_input)