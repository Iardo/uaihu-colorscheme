// comment
/// Doc comment
//! Module doc comment
const std = @import("std");
const Allocator = std.mem.Allocator;

const MAX_COUNT: usize = 10;

const Color = enum { red, green, blue };

const Point = struct {
    x: f64,
    y: f64 = 0.0,

    pub fn distance(self: Point, other: Point) f64 {
        return std.math.sqrt(std.math.pow(f64, self.x - other.x, 2));
    }
};

const Value = union(enum) {
    int: i64,
    float: f64,
    none,
};

const Error = error{ BadInput, OutOfMemory };

fn square(comptime T: type, value: T) T {
    return value * value;
}

fn divide(a: f64, b: f64) Error!f64 {
    if (b == 0.0) return error.BadInput;
    return a / b;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var list = std.ArrayList(i32).init(allocator);
    defer list.deinit();

    const text = "Hello, \"World\"\n";
    const multiline =
        \\multi-line
        \\string
    ;
    const letter = 'a';
    const ratio = 3.14e-2;
    const hex = 0xFF;
    var counter: usize = 0;
    var maybe: ?i32 = null;
    const numbers = [_]i32{ 1, 2, 3, 4 };

    for (numbers, 0..) |item, index| {
        if (item > 2 and maybe == null) continue;
        try list.append(@intCast(index));
    }

    while (counter < MAX_COUNT) : (counter += 1) {
        if (counter == 5) break;
    }

    const result = divide(1, 0) catch |err| switch (err) {
        error.BadInput => 0.0,
        else => return err,
    };

    switch (counter) {
        0 => std.debug.print("zero\n", .{}),
        1...5 => std.debug.print("small\n", .{}),
        else => std.debug.print("{s} {c} {d} {d} {d} {s}\n", .{ text, letter, ratio, hex, result, multiline }),
    }
    _ = .{ square(i32, 3), Color.red, Point{ .x = 1 } };
}
