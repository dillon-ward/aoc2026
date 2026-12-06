forest = []
File.foreach("day3.txt"){|line| forest << line}

def get_squares(forest)
    total = 0
    forest.each_with_index do |line, index|
        start_pos = line.index('#')
        while start_pos
            next_pos = line.index('#', start_pos + 1)
            while next_pos
                temp = index + next_pos - start_pos
                break if forest[temp].nil?
                total += 1 if forest[temp][start_pos] == '#' and forest[temp][next_pos] == '#'
                next_pos = line.index('#', next_pos + 1)
            end
            start_pos = line.index('#', start_pos + 1)
        end
    end
    total
end

def get_new_squares(forest)
    total = 0
    forest.each_with_index do |line, index|
        start_pos = line.index('#')
        while start_pos
            for i in index..forest.length() - 1
                for j in start_pos + 1..line.length() - 1
                    if forest[i][j] == '#'
                        temp1 = [index + j - start_pos, start_pos - i + index]
                        temp2 = [i + j - start_pos, j - i + index]
                        break if temp1[1] < 0 or temp2[0] > forest.length() - 1  
                        total += 1 if forest[temp1[0]][temp1[1]] == '#' and forest[temp2[0]][temp2[1]] == '#'
                    end
                end
            end
            start_pos = line.index('#', start_pos + 1)
        end
    end
    total
end

puts get_squares(forest)
puts get_new_squares(forest)