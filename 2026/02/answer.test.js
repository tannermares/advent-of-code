#!/usr/bin/env node --test

const { describe, test } = require('node:test')
const assert = require('assert')
const { part1, part2, SAMPLE } = require('./answer.js')

describe('day02', () => {
  test('part1', (t) => {
    SAMPLE ? assert.strictEqual(part1(), 23) : assert.strictEqual(part1(), 3625)
  })

  test('part2', (t) => {
    SAMPLE
      ? assert.strictEqual(part2(), 103)
      : assert.strictEqual(part2(), 6007)
  })
})
