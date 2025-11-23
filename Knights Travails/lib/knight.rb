

class Knight
  attr_reader :board_size

  MOVES = [
    [2, 1], [1, 2], [-1, 2], [-2, 1],
    [-2, -1], [-1, -2], [1, -2], [2, -1]
  ]

  def initialize(board_size = 8)
    @board_size = board_size
  end

  def knight_moves(start, finish)
    queue = []
    visited = {}

    queue << [start, [start]]
    visited[start] = true

    until queue.empty?
      current_pos, path = queue.shift

      if current_pos == finish
        puts "You made it in #{path.length - 1} moves! Here's your path:"
        path.each { |p| p puts p }
        return path
      end

      MOVES.each do |dx, dy|
        new_pos = [current_pos[0] + dx, current_pos[1] + dy]

        next unless valid_position?(new_pos)
        next if visited[new_pos]

        visited[new_pos] = true
        queue << [new_pos, path + [new_pos]]
      end
    end
  end

  private

  def valid_position?(pos)
    pos.all? { |c| c.between?(0, board_size - 1) }
  end
end
