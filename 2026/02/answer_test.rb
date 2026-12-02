#!/usr/bin/env ruby
# frozen_string_literal: true

require 'test/unit'
require 'stringio'
require_relative 'answer'

# Test Day 02
class TestDay02 < Test::Unit::TestCase
  def test_part1
    Day02::SAMPLE ? assert_equal(35, Day02.part1) : assert_equal(3625, Day02.part1)
  end

  def test_part2
    omit
    Day02::SAMPLE ? assert_equal(nil, Day02.part2) : assert_equal(nil, Day02.part2)
  end
end
