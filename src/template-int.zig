const std = @import("std");
const aoc = @import("../common.zig");
pub fn run(input: aoc.Input) !aoc.Output {
    var part1: aoc.OutputPart1 = 0;
    var part2: aoc.OutputPart2 = 0;

    return aoc.Output{ .part1 = part1, .part2 = part2 };
}

test "2024-x" {
    try aoc.testPart1(0, run(""));
    try aoc.testPart2(0, run(""));
}
