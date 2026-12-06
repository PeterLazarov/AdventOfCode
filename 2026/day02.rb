input_path = ARGV.fetch(0, File.join(__dir__, "inputs", "#{File.basename(__FILE__, ".rb")}.txt"))
input = File.read(input_path, chomp: true)
program = input.strip.chars

def distance(program)
  program.map { 'roygbv'.index(it) }.reduce(0) do |pos, i|
    pos + 6 - (pos - i) % 6
  end
end

def optimise(chars)
  pos = 0

  chars.length.times.map do
    i = chars.each_index.max_by { |i| ('roygbv'.index(chars[i]) - pos - 1) % 6 + 1 }
    char = chars.delete_at(i)
    pos = 'roygbv'.index(char)
    char
  end
end

puts "Part 1: #{distance(program)}"
puts "Part 2: #{distance(optimise(program))}"
