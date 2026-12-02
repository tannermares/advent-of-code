#!/usr/bin/env ruby
# frozen_string_literal: true

# Day 02
module Day02
  SAMPLE = false
  INPUT_PATH = File.join(File.dirname(__FILE__), SAMPLE ? 'sample.txt' : 'input.txt').freeze
  INPUT = File.readlines(INPUT_PATH)
  WAY_POINTS = %w[r o y g b v].freeze
  # o, b, b, v, b
  def self.part1
    distance = 0
    start = 'r'
    INPUT.first.chomp.chars.each do |char|
      start_index = WAY_POINTS.index(start)
      dest_index = WAY_POINTS.index(char)
      distance += dest_index > start_index ? dest_index - start_index : (dest_index - start_index) + 6
      # puts({
      #        'start' => start,
      #        'dest' => char,
      #        'start_index' => start_index,
      #        'dest_index' => dest_index,
      #        'distance' => distance
      #      })
      start = char
    end
    distance
  end

  def self.part2
    INPUT.sum do |row|
    end
  end
end
