COLORS = {
  'r' => 0,
  'o' => 1,
  'y' => 2,
  'g' => 3,
  'b' => 4,
  'v' => 5
}.freeze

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

raw_input = File.read('input.txt')
clean_input = raw_input.strip
result = calculate_distance(clean_input)

puts result
