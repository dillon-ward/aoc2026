program = File.read("day2.txt").delete("\n")

def get_distance(prog) 
  distance = 0
  points = {'r' => 1, 'o'=> 2, 'y' => 3, 'g' => 4, 'b' => 5, 'v' => 6}
  curr = 'r'
  prog.each_char do |c|
    distance += points[curr] < points[c] ? points[c] - points[curr] : 6 - points[curr] + points[c]
    curr = c
  end
  distance
end

puts get_distance(program)
puts get_distance(program.each_char.sort_by{|c| ['r', 'v', 'b', 'g', 'y', 'o'].index(c)}.join)