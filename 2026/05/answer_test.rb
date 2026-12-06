#!/usr/bin/env ruby
# frozen_string_literal: true

require 'test/unit'
require 'stringio'
require_relative 'answer'

# Test Day 05
class TestDay05 < Test::Unit::TestCase
  def test_part1
    Day05::SAMPLE ? assert_equal(4268, Day05.part1) : assert_equal(27_059, Day05.part1)
  end

  def test_part2
    omit
    Day05::SAMPLE ? assert_equal(35_332_647, Day05.part2) : assert_equal(nil, Day05.part2)
  end
end
