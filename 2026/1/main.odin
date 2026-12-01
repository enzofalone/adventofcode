package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	filepath := "input"
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		fmt.eprintfln("failed to read file %s: %v", filepath, err)
		return
	}
	defer delete(data, context.allocator)

	m := make(map[int]int)
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		n, ok := strconv.parse_int(line)
		if !ok {
			return
		}
		m[n] += 1
	}

	entry :: struct {
		key:   int,
		value: int,
	}

	entries := make([]entry, len(m))
	i := 0
	for k, v in m {
		entries[i] = entry{k, v}
    i += 1
	}

	// insertion sort
	for i := 1; i < len(entries); i += 1 {
    curr := entries[i]
    j := i - 1

    for j >= 0 && entries[j].value > curr.value {
      tmp := entries[j]
      entries[j] = curr
      entries[j+1] = tmp
      j -= 1
    }
	}

  result1 := 1
  result2 := 1
  for i := 0; i < 3; i += 1 {
    result1 *= entries[len(entries)-1-i].key
    result2 *= entries[i].key
  }
  fmt.println(result1, result2)
}
