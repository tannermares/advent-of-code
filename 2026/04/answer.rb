#!/usr/bin/env ruby
# frozen_string_literal: true

# Day 04
module Day04
  SAMPLE = true
  INPUT_PATH = File.join(File.dirname(__FILE__), SAMPLE ? 'sample.txt' : 'input.txt').freeze
  INPUT = File.readlines(INPUT_PATH)
  CHARS = %w[r o y g b v]

  def self.part1
    INPUT.sum do |row|
      counter(row)
    end
  end

  def self.part2
    INPUT.sum do |row|
    end
  end

  def self.counter(row)
    pattern = [row[0]]
    pattern_index = 0
    pattern_found = false
    question_indexes = (0..row.size-1).select { |i| row[i] == '?' }
    possible_indexes = Array.new(question_indexes.size).fill(0)

    until pattern_found do
      temp_row = row.dup.strip!
      temp_row.chars.each do |char|
        if char == pattern[pattern_index]
          puts "pattern_index: #{pattern_index}"
          pattern_index = (pattern_index + 1) % pattern.size
        else
          pattern << char
          return if pattern.length > 5
          puts "temp pattern: #{pattern.join}"
          pattern_index = 0
        end
      end

      pattern_found = true
    end

    puts "final pattern: #{pattern.join}"

    pattern.length
  end
end
