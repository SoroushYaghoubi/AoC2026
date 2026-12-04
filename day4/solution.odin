package main

import "core:fmt"
import "core:strings"

input :: #load("input.txt", string)
insts := "roygbv"

// ?g|brgb
// ^
// prefix_cursor
match_offset :: proc(str: string, start: int, win: int) -> bool {
    ref : u8 = '?'
    for i:=start; i<len(str); i+=win {
        if str[i] == '?' do continue
        if ref == '?' do ref = str[i]
        else if str[i] != ref do return false
    }
    return true
}

find_shortest_prefix :: proc(inp: string) -> int {
    again: for win in 1..=len(inp) {
        for prefix_cursor in 0..<win {
            if !match_offset(inp, prefix_cursor, win) {
                continue again
            }
        }
        return win
    }

    return len(inp)
}

part_1 :: proc() -> int {
    lines := strings.split_lines(strings.trim_space(input))

    counter : int
    for line in lines {
        counter += find_shortest_prefix(line)
    }

    return counter
}

part_2 :: proc() -> int {
    lines := strings.split_lines(strings.trim_space(input))    
    flat := strings.concatenate(lines)

    return find_shortest_prefix(flat)
}

main :: proc() {
    fmt.println(part_2())
}