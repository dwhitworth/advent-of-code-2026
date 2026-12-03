# Part A

grid = File.readlines('input.txt', chomp: true)
#Part B transpose the grid
# grid = grid.map(&:chars).transpose.map(&:join) # DOESN'T WORK :D
# print grid
height = grid.length
width = grid[0].length

square_count = 0

(0...height).each do |row|
  (0...width).each do |col|
    next if grid[row][col] != '#'

    max_row_dist = height - 1 - row
    max_col_dist = width - 1 - col
    max_side_length = [max_row_dist, max_col_dist].min

    (1..max_side_length).each do |side_length|
      top_right = grid[row][col + side_length]
      bottom_left = grid[row + side_length][col]
      bottom_right = grid[row + side_length][col + side_length]

      if top_right == '#' && bottom_left == '#' && bottom_right == '#'
        square_count += 1
      end
    end
  end
end

puts square_count

puts "Part A 325"
