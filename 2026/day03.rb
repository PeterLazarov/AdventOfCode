require "set"

def find_bangs(line) = line.chars.each_index.select { line[it] == '#' }

def tree?(bangs, row, col)
  row.between?(0, bangs.length - 1) && bangs[row].include?(col)
end

def search(rotated = false)
  input_path = ARGV.fetch(0, File.join(__dir__, "inputs", "#{File.basename(__FILE__, ".rb")}.txt"))
  input = File.readlines(input_path, chomp: true)
  bangs = input.map { find_bangs(it).to_set }
  squares = Set.new

  bangs.each_with_index do |columns, row|
    other_rows = rotated ? (row...bangs.length) : [row]

    columns.each do |col|
      other_rows.each do |other_row|
        bangs[other_row].each do |other_col|
          next if other_row == row && other_col <= col

          row_offset = other_row - row
          col_offset = other_col - col
          offsets = rotated ? [[-col_offset, row_offset], [col_offset, -row_offset]] : [[col_offset, 0]]

          offsets.each do |row_shift, col_shift|
            third_row = row + row_shift
            third_col = col + col_shift
            fourth_row = other_row + row_shift
            fourth_col = other_col + col_shift

            next unless tree?(bangs, third_row, third_col) && tree?(bangs, fourth_row, fourth_col)

            squares << [[row, col], [other_row, other_col], [third_row, third_col], [fourth_row, fourth_col]].sort
          end
        end
      end
    end
  end

  squares.length
end

puts "Part 1: #{search}"
puts "Part 2: #{search(true)}"
