class Board
  attr_accessor :board

  WIN_POSITIONS = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [1, 4, 7], [2, 5, 8], [3, 6, 9], [1, 5, 9], [3, 5, 7]]

  def initialize
    @board = (1..9).to_a
  end

  def print
    puts " #{@board[0]} | #{@board[1]} | #{@board[2]} "
    puts '---+---+---'
    puts " #{@board[3]} | #{@board[4]} | #{@board[5]} "
    puts '---+---+---'
    puts " #{@board[6]} | #{@board[7]} | #{@board[8]} "
  end

  def place(pos, move)
    @board[pos - 1] = move
  end

  def move_valid?(pos)
    available_moves.include?(pos)
  end

  def available_moves
    p @board.select { |value| !%w(X 0).include?(value) }
    @board.select { |value| !%w(X 0).include?(value) }
  end

  def full?
    available_moves.empty?
  end

  def val(pos)
    @board[pos - 1]
  end
end
