// https://adventofcode.com/2017/day/1
//
// Contract: puzzle input on stdin; print part 1, then part 2, one per line.
//   node other/node/2017/day01.mjs < inputs/2017/01.txt
//   mix aoc.solve 2017 1 --lang node

import { readFileSync } from "node:fs";

export const parse = (input) => [...input.trim()].map(Number);

const captcha = (digits, offset) =>
  digits.reduce(
    (sum, digit, i) => (digit === digits[(i + offset) % digits.length] ? sum + digit : sum),
    0,
  );

export const part1 = (input) => captcha(parse(input), 1);

export const part2 = (input) => {
  const digits = parse(input);
  return captcha(digits, digits.length / 2);
};

if (import.meta.main ?? process.argv[1] === new URL(import.meta.url).pathname) {
  const input = readFileSync(0, "utf8");
  console.log(part1(input));
  console.log(part2(input));
}
