const std = @import("std");
const aoc = @import("../common.zig");
const ParseT = i8;
const NumT = i8;
const max_line_n = 8;

fn diff(T: type, a: T, b: T) T {
    return if (a > b) a - b else b - a;
}

fn is_safe(nums: []const NumT, allow_removal: bool) bool {
    const decline = nums[0] > nums[1];
    var violations: u32 = 0;

    for (nums, 0..) |num, idx| {
        if (idx == 0) continue;

        const prev = nums[idx - 1];
        const delta = diff(NumT, prev, num);

        if ((decline and prev < num) or (!decline and prev > num) or delta < 1 or delta > 3) {
            violations += 1;
            if (violations > @as(u32, if (allow_removal) 1 else 0)) {
                return false;
            }
        }
    }
    return true;
}

pub fn run(input: aoc.Input) !aoc.Output {
    var part1: i64 = 0;
    var part2: i64 = 0;

    var lines = aoc.splitLines(input);

    while (lines.next()) |line| {
        var nums: [max_line_n]NumT = undefined;
        var nums_len: usize = 0;
        var split_line = aoc.splitScalar(line, ' ');

        while (split_line.next()) |num_s| {
            if (nums_len >= max_line_n) return error.OutOfBounds;
            nums[nums_len] = try aoc.parseInt(ParseT, num_s);
            nums_len += 1;
        }
        const nums_slice = nums[0..nums_len];

        // Part 1: Check if the report is inherently safe without modifications.
        if (is_safe(nums_slice, false)) {
            part1 += 1;
            part2 += 1; // Also counts for part 2 since no modifications needed
            continue;
        }

        // Part 2: Check if removing a single element makes it safe
        if (is_safe(nums_slice, true)) {
            part2 += 1;
        }
    }

    return aoc.Output{ .part1 = part1, .part2 = part2 };
}

test "2024-2" {
    try aoc.testBoth(2, 4, run(
        \\7 6 4 2 1
        \\1 2 7 8 9
        \\9 7 6 2 1
        \\1 3 2 4 5
        \\8 6 4 4 1
        \\1 3 6 7 9
        \\
    ));

    // Edge cases
    try aoc.testPart2(2, run(
        \\14 13 14 17 20 22 25 27
        \\81 83 82 79 77 75 74 71
        \\
    ));
}
