class Player
  attr_accessor :name, :move, :opponent

  def initialize(n, m)
    @name = n
    @move = m
  end

  def set_opponent(player)
    @opponent = player
  end

  def won?(board)
    board.class::WIN_POSITIONS.any? do |pattern|
      pattern.all? { |pos| board.val(pos) == move }
    end
  end
end