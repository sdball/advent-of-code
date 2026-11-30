# https://adventofcode.com/2017/day/1
#
# Contract: puzzle input on stdin; print part 1, then part 2, one per line.
#   ruby other/ruby/2017/day01.rb < inputs/2017/01.txt
#   mix aoc.solve 2017 1 --lang ruby
#
# Originally from sdball/advent-of-code-2017 (day1/solution1.rb and solution2.rb).

class Captcha
  def self.solve(input, offset)
    list = split_input(input)
    result = 0
    list.each_with_index do |item, index|
      next_item = list[(index + offset.call(list.length)) % list.length]
      result += item if item == next_item
    end
    result
  end

  def self.split_input(input)
    String(input).strip.split("").map { |e| Integer(e) }
  end
end

def part1(input)
  Captcha.solve(input, ->(_length) { 1 })
end

def part2(input)
  Captcha.solve(input, ->(length) { length / 2 })
end

if $PROGRAM_NAME == __FILE__
  input = $stdin.read
  puts part1(input)
  puts part2(input)
end
