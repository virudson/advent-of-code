input = File.read(File.join(File.dirname(__FILE__), 'input.txt'))
            .split("\n")
            .map(&:chars)
@block_height = input.size
@block_width = input.first.size
@block_map = input.each_with_object([]).with_index do |(row, map), r_idx|
  row.each_with_index do |col, c_idx|
    map << [r_idx, c_idx] if col == '#'
  end
end

points = @block_map.to_a
points.sum do |r1, c1|
  points.count do |r2, c2|
    # compare 2 points finding direction between 2 points
    #
    # dr = r2 - r1 row (vertical)
    # +: lower r1
    # 0: same row
    # -: upper r1
    # dc = c2 - c1 col (horizontal)
    # +: right of c1
    # 0: same column
    # -: left of c1
    dr = r2 - r1
    dc = c2 - c1

    # filter out when NOT down right ↘
    # can be any direction I just choose down right
    next false unless dr >= 0 && dc > 0

    # find other corner of square point 3 (r3,c3), point 4 (r4, c4)
    r3 = r2 - dc
    c3 = c2 + dr
    r4 = r1 - dc
    c4 = c1 + dr

    # check if corner exists in map
    next false if r3.negative? || r4.negative? || c3 >= @block_width || c4 >= @block_width

    input[r3][c3] == '#' && input[r4][c4] == '#'
  end
end
