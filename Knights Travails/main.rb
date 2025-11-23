# main.rb

require_relative 'lib/knight'

knight = Knight.new

puts "Enter start coordinates (x y):"
start = gets.chomp.split.map(&:to_i)

puts "Enter finish coordinates (x y):"
finish = gets.chomp.split.map(&:to_i)

knight.knight_moves(start, finish)
