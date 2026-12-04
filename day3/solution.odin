package main

import "core:fmt"
import "core:strings"

input :: #load("input.txt", string)

part_1 :: proc() -> int {
    jungle := strings.split_lines(strings.trim_space(input))
    defer delete(jungle)

    map_size := len(jungle)

    counter := 0
    for i in 0..<map_size {
        for j in 0..<map_size {
            if jungle[i][j] != '#' { continue }
            fmt.println("i: ", i, "j: ", j, "     ", jungle[i][j])

            max_possible_square_side_length := map_size - max(i, j)

            for x in 1..<max_possible_square_side_length {
                if  jungle[i+x][j+x] != '#' ||
                    jungle[i+x]  [j] != '#' ||
                    jungle[i]  [j+x] != '#' 
                {
                    continue
                }

                counter += 1
            }
        }
    }

    return counter
}

// #..#
// ....
// ....
// #..#

part_2 :: proc() -> int {
    jungle := strings.split_lines(strings.trim_space(input))
    defer delete(jungle)

    map_size := len(jungle)

    counter := 0
    for i in 0..<map_size {
        for j in 0..<map_size {
            max_possible_square_side_length := map_size - max(i, j)

            for l in 2..=max_possible_square_side_length {
                counter += count_edge_square(jungle, i, j, l)
            }
        }
    }

    return counter
}


main :: proc() {
    jungle := strings.split_lines(strings.trim_space(input))
    defer delete(jungle)

    map_size := len(jungle)


    fmt.println(part_2())
}

count_edge_square :: proc(m: []string, x, y, l: int) -> int {
    count := 0
    for add in 0..<l-1 {
        if m[x+add][y]           != '#' ||   // left side
           m[x+l-1][y+add]       != '#' ||   // bottom side
           m[x+l-1-add][y+l-1]   != '#' ||   // right side
           m[x][y+l-1-add]       != '#'      // top side
        {
            continue
        }
        count += 1
    }
    return count
}
