package main
import "core:fmt"
import "core:strings"

input   :: #load("input.txt", string)
pattern := "roygbv"
//           ^

all_zero :: proc(hm: map[rune]int) -> bool {
    for k, v in hm {
        if v != 0 { return false }
    }
    return true
}

part_1 :: proc() -> int {
    counter := 0
    cursor  := 0
    for goal in strings.trim_space(input) {
        cursor = (cursor + 1) % 6
        counter += 1

        for rune(pattern[cursor]) != goal {
            cursor = (cursor + 1) % 6
            counter += 1
        }
    }

    return counter
}

part_2 :: proc() -> int {
    program := strings.trim_space(input)
    table := make(map[rune]int)
    defer delete(table)
    for r in program do table[r] += 1

    cursor, steps := 0, 0
    for _ in program {                  // one move per instruction
        for i in 0..<6 {
            idx := (cursor - i + 6) % 6
            c := rune(pattern[idx])
            if table[c] > 0 {
                steps += 6 - i
                table[c] -= 1
                cursor = idx
                break
            }
        }
    }
    return steps
}
main :: proc() {

    table := make(map[rune]int)
    for r in strings.trim_space(input) { table[r] += 1 }

    cursor := 0
    step_counter := 0

    for !all_zero(table) {
        for i:=0; i<6; i+=1 {
            candid_idx := (cursor-i+6)%6
            candidate := rune(pattern[candid_idx])

            if table[candidate] > 0 { 
                step_counter += 6-i
                table[candidate] -= 1

                cursor = candid_idx

                break
            }
        }
    }

    fmt.print(step_counter)
    // fmt.println(part_1())
}