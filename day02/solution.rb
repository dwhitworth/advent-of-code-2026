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

def calculate_max_distance(program)
  counts = Array.new(6, 0)
  instructions = program.chars

  instructions.each do |color|
    idx = COLORS[color]
    counts[idx] += 1
  end

  current_pos = 0
  total_distance = 0
  total_steps = instructions.length

  total_steps.times do
    [6, 5, 4, 3, 2, 1].each do |step|
      target = (current_pos + step) % 6

      if counts[target] > 0
        counts[target] -= 1
        total_distance += step
        current_pos = target
        break
      end
    end
  end

  total_distance
end

puts calculate_max_distance(clean_input)