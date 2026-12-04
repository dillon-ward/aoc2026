ids = Hash.new(0)
File.foreach("day1.txt"){|line| ids[line.to_i] += 1}

puts ids.sort_by{|k, v| v}[-3..].map{|e| e[0]}.inject(:*)
puts ids.sort_by{|k, v| v}[..2].map{|e| e[0]}.inject(:*)