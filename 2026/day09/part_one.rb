BASE_TIME = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}
DELTA = {
  U: [-1, 0],
  D: [1, 0],
  L: [0, -1],
  R: [0, 1]
}
DIRECTIONS = {
  '|' => [:U, :D],
  '-' => [:L, :R],
  'F' => [:D, :R],
  '7' => [:D, :L],
  'L' => [:U, :R],
  'J' => [:U, :L]
}
OPPOSITE = {
  U: :D,
  D: :U,
  L: :R,
  R: :L
}

grid = File.readlines(File.join(File.dirname(__FILE__), 'input.txt')).map { it.strip.chars }

row_size = grid.size
col_size = grid[0].size

loop do
  changed = false

  (0...row_size).each do |r|
    (0...col_size).each do |c|
      next unless grid[r][c] == '.'

      must_connect = []
      cannot_connect = []

      # check around node
      [:U, :D, :L, :R].each do |direction|
        dr, dc = DELTA[direction]
        next_r = r + dr
        next_c = c + dc
        is_overflow = next_r < 0 ||
                      next_c < 0 ||
                      next_r >= row_size ||
                      next_c >= col_size

        if is_overflow
          cannot_connect << direction
          next
        end

        next_node = grid[next_r][next_c]
        case next_node
        when '.' then next # unresolve
        when '#' then cannot_connect << direction
        else
          # check is next node force to connect
          if DIRECTIONS[next_node].include?(OPPOSITE[direction])
            must_connect << direction
          else
            cannot_connect << direction
          end
        end
      end

      # get direction from around node
      directions = if must_connect.size == 2
                     must_connect
                   elsif cannot_connect.size == 2
                     [:U, :D, :L, :R] - cannot_connect
                   end

      # select node by direction
      if directions
        grid[r][c] = DIRECTIONS.key(directions.sort_by { |d| [:U, :D, :L, :R].index(d) })
        changed = true
      end
    end
  end

  break unless changed
end

total_time = 0
(0...row_size).each do |r|
  (0...col_size).each do |c|
    cell = grid[r][c]
    next if cell == '.' || cell == '#'

    position_factor = 1 + r + (1000 * c)
    total_time += BASE_TIME[cell] * position_factor
  end
end

total_time
