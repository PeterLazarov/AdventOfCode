input_path = ARGV.fetch(0, File.join(__dir__, "inputs", "#{File.basename(__FILE__, ".rb")}.txt"))
input = File.readlines(input_path, chomp: true)

def part_one(input)
  input.tally.max_by(3, &:last).map(&:first).reduce(1) { | product, num| product * num.to_i }
end

def part_two(input)
  input.tally.min_by(3, &:last).map(&:first).reduce(1) { |product, num| product * num.to_i }
end

puts "Part 1: #{part_one(input)}"
puts "Part 2: #{part_two(input)}"
