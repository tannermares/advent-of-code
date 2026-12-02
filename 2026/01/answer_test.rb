#!/usr/bin/env ruby
# frozen_string_literal: true

require 'test/unit'
require 'stringio'
require_relative 'answer'

# Test Day 01
class TestDay01 < Test::Unit::TestCase
  def test_part1
    Day01::SAMPLE ? assert_equal(186_276, Day01.part1) : assert_equal(50_516_100, Day01.part1)
  end

  def test_part2
    Day01::SAMPLE ? assert_equal(193_050, Day01.part2) : assert_equal(65_444_400, Day01.part2)
  end
end
