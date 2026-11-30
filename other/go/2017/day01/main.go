// https://adventofcode.com/2017/day/1
//
// Contract: puzzle input on stdin; print part 1, then part 2, one per line.
//
//	(cd other/go && go run ./2017/day01) < inputs/2017/01.txt
//	mix aoc.solve 2017 1 --lang go
package main

import (
	"fmt"
	"io"
	"os"
	"strings"
)

func parse(input string) []int {
	var digits []int
	for _, r := range strings.TrimSpace(input) {
		digits = append(digits, int(r-'0'))
	}
	return digits
}

func captcha(digits []int, offset int) int {
	sum := 0
	for i, d := range digits {
		if d == digits[(i+offset)%len(digits)] {
			sum += d
		}
	}
	return sum
}

func part1(input string) any {
	return captcha(parse(input), 1)
}

func part2(input string) any {
	digits := parse(input)
	return captcha(digits, len(digits)/2)
}

func main() {
	data, err := io.ReadAll(os.Stdin)
	if err != nil {
		panic(err)
	}
	input := string(data)
	fmt.Println(part1(input))
	fmt.Println(part2(input))
}
