#!/usr/bin/env node

const SAMPLE = true
const path = require('path')
const fs = require('fs')
const input = fs
  .readFileSync(path.resolve(__dirname, SAMPLE ? 'sample.txt' : 'input.txt'))
  .toString()
  .split('\n')

function part1() {
  const map = {}

  input.forEach((row) => {
    const id = parseInt(row.trim(), 10)
    map[id] = map[id] ? map[id] + 1 : 1
  })

  return Object.entries(map)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 3)
    .map(([k, _]) => k)
    .reduce((acc, n) => acc * n)
}

function part2() {
  const map = {}

  input.forEach((row) => {
    const id = parseInt(row.trim(), 10)
    map[id] = map[id] ? map[id] + 1 : 1
  })

  return Object.entries(map)
    .sort((a, b) => a[1] - b[1])
    .slice(0, 3)
    .map(([k, _]) => k)
    .reduce((acc, n) => acc * n)
}

module.exports = { part1, part2, SAMPLE }
