#!/usr/bin/env ruby
# frozen_string_literal: true

require 'test/unit'
require 'stringio'
require_relative 'answer'

# Test Day 02
class TestDay02 < Test::Unit::TestCase
  def test_part1
    Day02::SAMPLE ? assert_equal(23, Day02.part1) : assert_equal(3625, Day02.part1)
  end

  def test_part2
    Day02::SAMPLE ? assert_equal(103, Day02.part2) : assert_equal(6007, Day02.part2)
  end
end
