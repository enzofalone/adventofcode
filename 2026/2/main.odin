package main

import "core:fmt"
import "core:os"
import "core:strings"

part_1 :: proc(input: string) {

	pattern := "roygbv"
	pattern_i := 0

  
	input_i := 0
	traveled := 0
	for input_i < len(input) { 
		next_char := input[input_i]

		pattern_i += 1 // at least move once
		if pattern_i == len(pattern) {
			pattern_i = 0
		}

		traveled += 1

		if next_char == pattern[pattern_i] {
			input_i += 1
			fmt.printfln("found char=%c at i=%d, input_i=%d", next_char, traveled, input_i)
		}

	}
	fmt.printfln("traveled=%d", traveled)
}

part_2 :: proc(input: string) {

	pattern := "roygbv"

	// suppose that our input is "rybryb"
	// we always start at 'r'
	// going back to 'r' is 6 movements traveled.
	//
	// this means that after reaching the same letter,
	// the same letter is the best path forward. 'rr'
	//
	// once all of the same letters are exhausted (e.g. 'r'),
	// we need to go to the next character furthest from 'r'.
	// this would be 'b'
	//
	// general rules would be
	// 1. same character until exhausted.
	// 2. next character is the one furthest from the current one.

	b := strings.builder_make()
	defer strings.builder_destroy(&b)

	freq := make(map[rune]int)
	for c in input {
    if c == '\n'{
      // it's always the newlines...
      // trimming is for losers
      continue
    }
		freq[c] += 1
	}

	curr := 'r' // we always start on red
  // the furthest character can be found by walking back
  // program roygbv
  // vrvbvg
	for len(freq) > 0 {
    // write all the characters
		for _ in 0 ..< freq[curr] {
			strings.write_rune(&b, curr)
		}
		delete_key(&freq, curr)

		// look for the next furthest character starting from the end of the list
		for i := len(pattern) - 1; i > 0; i -= 1 {
			pattern_rune := rune(pattern[i])
			if freq[pattern_rune] > 0 {
        fmt.println("next write", pattern_rune) 
        fmt.println("remaining", freq)
				curr = pattern_rune
				break
			}
		}

	}

  rearranged := strings.to_string(b)
	fmt.println(rearranged)

  part_1(rearranged)
}

main :: proc() {
	data, err := os.read_entire_file_from_path("input", context.allocator)
	if err != nil {
		fmt.eprintfln("error reading file: %v", err)
		return
	}
	defer delete(data, context.allocator)
  

	input := string(data)
  input = strings.trim_space(input)

	part_1(input)

	part_2(input)

}
