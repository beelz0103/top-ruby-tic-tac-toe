require_relative 'player'
require_relative 'board'

class Game
  attr_accessor :board, :current_player

  def initialize
    create_players
    @board = Board.new
  end

  def create_players
    @current_player = Player.new('Player1', 'X')
    @current_player.set_opponent(Player.new('Player2', '0'))
    @current_player.opponent.set_opponent(@current_player)
  end

  def game_over?
    @current_player.won?(board) || @board.full?
  end

  def play
    while true
      @board.print
      puts "#{@current_player.name}, pick a move"

      while true
        pos = gets.chomp.to_i
        break if @board.move_valid?(pos)
        puts "Invalid move, pick one from: #{@board.available_moves}"
      end

      @board.place(pos, @current_player.move)

      break if game_over?

      @current_player = @current_player.opponent
    end
  end

  def print_results
    @board.print

    if @current_player.won?(board)
      puts "#{@current_player.name} won"
    else
      puts "It's a draw"
    end
  end
end
