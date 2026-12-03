package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:slice"

_input := #load("input.txt", string)

main :: proc() {
    input := _input
    table : map[int]int
    defer delete(table)

    for line in strings.split_lines_iterator(&input) {
        n, ok := strconv.parse_int(line)
        table[n] += 1
    }

    winner_key : [3]int
    for i := 0; i<3; i+=1 {
        max_key : int 
        for k, v in table {
            max_key = k
            break
        }

        for k, v in table {
            if table[k] > table[max_key] {
                max_key = k
            }
        }
        winner_key[i] = max_key
        table[max_key] = 0
    }

    fmt.println(winner_key[0]*winner_key[1]*winner_key[2])
}