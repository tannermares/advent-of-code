#!/usr/bin/env ruby
# frozen_string_literal: true

# Day 01
module Day01
  SAMPLE = false
  INPUT_PATH = File.join(File.dirname(__FILE__), SAMPLE ? 'sample.txt' : 'input.txt').freeze
  INPUT = File.readlines(INPUT_PATH)

  def self.part1
    map = INPUT.each_with_object({}) do |row, acc|
      id = row.strip.to_i
      acc[id] = acc[id] ? acc[id] + 1 : 1
    end
    map.sort_by { |_, v| -v }.first(3).map { |k, _| k }.reduce(:*)
  end

  def self.part2
    map = INPUT.each_with_object({}) do |row, acc|
      id = row.strip.to_i
      acc[id] = acc[id] ? acc[id] + 1 : 1
    end
    map.sort_by { |_, v| v }.first(3).map { |k, _| k }.reduce(:*)
  end
end
