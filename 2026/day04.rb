require "set"
input_path = ARGV.fetch(0, File.join(__dir__, "inputs", "#{File.basename(__FILE__, ".rb")}.txt"))
input = File.readlines(input_path, chomp: true)

def find_instruction_count(barcode)
  colors = barcode.chars

  (1..colors.length).find do |instruction_length|
    slots = Array.new(instruction_length)

    colors.each_with_index.all? do |color, index|
      next true if color == "?"

      slot = index % instruction_length
      if slots[slot].nil?
        slots[slot] = color
        true
      else
        slots[slot] == color
      end
    end
  end
end

puts "Part 1: #{ input.map { find_instruction_count(it) }.sum}"
puts "Part 2: #{ find_instruction_count input.join }"