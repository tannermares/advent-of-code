#!/usr/bin/env node --test

const { describe, test } = require('node:test')
const assert = require('assert')
const { part1, part2, SAMPLE } = require('./answer.js')

describe('day01', () => {
  test('part1', (t) => {
    SAMPLE
      ? assert.strictEqual(part1(), 186_276)
      : assert.strictEqual(part1(), 50_516_100)
  })

  test('part2', (t) => {
    SAMPLE
      ? assert.strictEqual(part2(), 193_050)
      : assert.strictEqual(part2(), 65_444_400)
  })
})
