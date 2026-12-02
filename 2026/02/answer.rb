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
      new_distance = dest_index - start_index
      distance += dest_index > start_index ? new_distance : new_distance + 6
      start = char
    end
    distance
  end

  VALUE_WAY_POINTS = %w[r v b g y o].freeze
  def self.part2
    distance = 0
    start = 'r'
    sorted = INPUT.first.chomp.chars.sort_by { |char| VALUE_WAY_POINTS.index(char) }

    sorted.each do |char|
      start_index = WAY_POINTS.index(start)
      dest_index = WAY_POINTS.index(char)
      new_distance = dest_index - start_index
      distance += dest_index > start_index ? new_distance : new_distance + 6
      start = char
    end

    distance
  end
end
