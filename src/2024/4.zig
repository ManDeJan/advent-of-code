const std = @import("std");
const aoc = @import("../common.zig");
fn FieldAdapter(x: comptime_int, y: comptime_int) type {
    _ = x;
    _ = y;
    return struct {
        field: []const u8,

        fn get() {
            
        }
    };
}

fn wordSearch(size: comptime_int, input: aoc.Input) !aoc.Output {
    const part1: aoc.OutputPart1 = 0;
    const part2: aoc.OutputPart2 = 0;

    _ = size;
    _ = input;

    aoc.print("hello\n", .{});

    return aoc.Output{ .part1 = part1, .part2 = part2 };
}

pub fn run(input: aoc.Input) !aoc.Output {
    // hardcoded size cases for test & input parameters
    const output = inline for (.{ 10, 140 }) |l| {
        if (input[l] == '\n') break wordSearch(l, input);
    } else unreachable;

    return output;
}

test "2024-4" {
    try aoc.testPart1(18, run(
        \\MMMSXXMASM
        \\MSAMXMSMSA
        \\AMXSXMAAMM
        \\MSAMASMSMX
        \\XMASAMXAMM
        \\XXAMMXXAMA
        \\SMSMSASXSS
        \\SAXAMASAAA
        \\MAMMMXMMMM
        \\MXMXAXMASX
        \\
    ));
    try aoc.testPart2(0, run(""));
}
