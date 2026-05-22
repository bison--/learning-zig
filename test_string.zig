const std = @import("std");

pub fn main() !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    // Initialize an ArrayList with an allocator.
    var list = std.ArrayList(u8).init(allocator);
    // `defer list.deinit()` makes sure the list's internal buffer is freed.
    defer list.deinit();

    // Append slices or individual bytes.
    try list.appendSlice("Hello, ");
    try list.appendSlice("world");
    try list.appendByte('!');

    // Get the resulting slice. The ArrayList still owns the data.
    const result: []const u8 = list.items;

    std.debug.print("Built string: {s}\n", .{result}); // Prints "Built string: Hello, world!"
}