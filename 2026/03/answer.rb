#!/usr/bin/env ruby
# frozen_string_literal: true

# Day 03
module Day03
  SAMPLE = true
  INPUT_PATH = File.join(File.dirname(__FILE__), SAMPLE ? 'sample.txt' : 'input.txt').freeze
  INPUT = File.readlines(INPUT_PATH)
  GRID = INPUT.map { |row| row.strip.chars }

  def self.part1
    tree_rows = Array.new(GRID.size) { [] }
    found = 0
    GRID.each_with_index do |row, i|
      row.each_with_index do |cell, j|
        next unless cell == '#'
        tree_rows[i] << j
      end
    end

    top_rows = tree_rows.map do |row|
      row.repeated_combination(2).map(&:uniq).select { |n| n.length > 1 }
    end

    top_rows.each_with_index do |top_row, i|
      top_row.each do |possible_top_left, possible_top_right|
        row_dist = possible_top_right - possible_top_left
        next if row_dist + i >= tree_rows.size

        possible_bottom_left = tree_rows[row_dist + i].include?(possible_top_left)
        possible_bottom_right = tree_rows[row_dist + i].include?(possible_top_right)
        next unless possible_bottom_left && possible_bottom_right

        found += 1
      end
    end

    found
  end

  def self.part2
    tree_rows = {}
    found = 0
    GRID.each_with_index do |row, i|
      row.each_with_index do |cell, j|
        next unless cell == '#'
        tree_rows[[i,j]] ||= []

        (i..GRID.size - 1).each do |k|
          (j + 1..row.size - 1).each do |l|
            tree_rows[[i,j]] << [k, l] if GRID[k][l] == '#'
          end
        end
      end
    end

    top_rows = tree_rows.map do |(i, j), row|
      row.map { |corner| [[i, j], corner] }
    end

    top_rows.each_with_index do |top_row, i|
      top_row.each do |possible_top_left, possible_top_right|
        row_dist = possible_top_right[0] - possible_top_left[0]
        col_dist = possible_top_right[1] - possible_top_left[1]

        possible_bottom_left = [possible_top_left[0] + col_dist, possible_top_left[1] - row_dist]
        possible_bottom_right = [possible_top_right[0] + col_dist, possible_top_right[1] - row_dist]

        next if possible_bottom_left[0] >= GRID.size || possible_bottom_left[1] < 0 || possible_bottom_right[0] >= GRID.size || possible_bottom_right[1] < 0

        bottom_left_valid = GRID[possible_bottom_left[0]][possible_bottom_left[1]] == '#'
        bottom_right_valid = GRID[possible_bottom_right[0]][possible_bottom_right[1]] == '#'

        next unless bottom_left_valid && bottom_right_valid

        found += 1
      end
    end

    found
  end
end
