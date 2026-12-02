#!/usr/bin/env node

const SAMPLE = false
const path = require('path')
const fs = require('fs')
const input = fs
  .readFileSync(path.resolve(__dirname, SAMPLE ? 'sample.txt' : 'input.txt'))
  .toString()
  .split('\n')
const WAY_POINTS = ['r', 'o', 'y', 'g', 'b', 'v']
const VALUE_WAY_POINTS = ['r', 'v', 'b', 'g', 'y', 'o']

function part1() {
  let distance = 0
  let start = 'r'

  input[0].split('').forEach((char) => {
    const start_index = WAY_POINTS.indexOf(start)
    const dest_index = WAY_POINTS.indexOf(char)
    const new_distance = dest_index - start_index
    distance += dest_index > start_index ? new_distance : new_distance + 6
    start = char
  })

  return distance
}

function part2() {
  let distance = 0
  let start = 'r'
  const sorted = input[0]
    .split('')
    .sort((a, b) => VALUE_WAY_POINTS.indexOf(a) - VALUE_WAY_POINTS.indexOf(b))
  sorted.forEach((char) => {
    const start_index = WAY_POINTS.indexOf(start)
    const dest_index = WAY_POINTS.indexOf(char)
    const new_distance = dest_index - start_index
    distance += dest_index > start_index ? new_distance : new_distance + 6
    start = char
  })

  return distance
}

module.exports = { part1, part2, SAMPLE }
