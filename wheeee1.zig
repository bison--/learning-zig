const std = @import("std");
const print = @import("std").debug.print;
//const print = @import("std").Io.File.stdout().writeStreamingAll;

pub fn main(_: std.process.Init) !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var progress: std.ArrayList(u8) = .empty;
    defer progress.deinit(allocator);

    for (0..5) |_| {
        try progress.append(allocator, '#');

        const result: []const u8 = progress.items;

        //std.debug.print("Built string: {s}\n", .{result}); // Prints "Built string: Hello, world!"

        print("{s}\n",.{result});
    }
}
