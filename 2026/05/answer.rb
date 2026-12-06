#!/usr/bin/env ruby
# frozen_string_literal: true

# Day 05
module Day05
  SAMPLE = true
  INPUT_PATH = File.join(File.dirname(__FILE__), SAMPLE ? 'sample.txt' : 'input.txt').freeze
  INPUT = File.readlines(INPUT_PATH)

  def self.part1
    buttons = INPUT[0].split.map do |row|
      if row.match(/\[(\d)\]/)
        ['+', ::Regexp.last_match(1)]
      elsif row.match(/\[\*(\d)\]/)
        ['*', ::Regexp.last_match(1)]
      elsif row.match(%r{\[/(\d)\]})
        ['/', ::Regexp.last_match(1)]
      elsif row.match(/\[(\d)->(\d)\]/)
        ['->', ::Regexp.last_match(1), ::Regexp.last_match(2)]
      elsif row.match(/\[(oct)\]/)
        ['oct']
      elsif row.match(/\[(bksp)\]/)
        ['bksp']
      end
    end

    buttons.repeated_permutation(3).map do |perm|
      subtotal = 0
      perm.each do |button|
        case button[0]
        when '+'
          subtotal = subtotal.zero? ? button[1].to_i : (subtotal.to_s + button[1].to_s).to_i
        when '*'
          subtotal *= button[1].to_i
        when '/'
          subtotal /= button[1].to_i
        when '->'
          subtotal = subtotal.to_s.gsub(button[1], button[2]).to_i
        when 'oct'
          subtotal = subtotal.to_s(8).to_i
        when 'bksp'
          subtotal = subtotal.to_s[0..-2].to_i
        end
      end
      subtotal
    end.uniq.sum
  end

  def self.part2
    buttons = INPUT[0].split.map do |row|
      if row.match(/\[(\d)\]/)
        ['+', ::Regexp.last_match(1)]
      elsif row.match(/\[\*(\d)\]/)
        ['*', ::Regexp.last_match(1)]
      elsif row.match(%r{\[/(\d)\]})
        ['/', ::Regexp.last_match(1)]
      elsif row.match(/\[(\d)->(\d)\]/)
        ['->', ::Regexp.last_match(1), ::Regexp.last_match(2)]
      elsif row.match(/\[(oct)\]/)
        ['oct']
      elsif row.match(/\[(bksp)\]/)
        ['bksp']
      end
    end

    buttons.repeated_permutation(buttons.length).map do |perm|
      subtotal = 0

      perm.each do |button|
        new_subtotal = subtotal

        case button[0]
        when '+'
          new_subtotal = subtotal.zero? ? button[1].to_i : (subtotal.to_s + button[1].to_s).to_i
        when '*'
          new_subtotal *= button[1].to_i
        when '/'
          new_subtotal /= button[1].to_i
        when '->'
          new_subtotal = subtotal.to_s.gsub(button[1], button[2]).to_i
        when 'oct'
          new_subtotal = subtotal.to_s(8).to_i
        when 'bksp'
          new_subtotal = subtotal.to_s[0..-2].to_i
        end

        subtotal = new_subtotal if new_subtotal.to_s.length <= 4
      end

      subtotal
    end.uniq.sum
  end
end
