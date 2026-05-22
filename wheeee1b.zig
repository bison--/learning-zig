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

fn ask_number(line_buffer: []u8, input: *std.io.Reader, output: *std.io.Writer) !i64 {
    try output.writeAll("A number please: ");
    // Flush to write all the message before read the line
    try output.flush();

    const input_line = try read_line(line_buffer, input);

    // Attempt to parse the line into an i64 in base 10.
    // If parsing fails (not a valid number or overflow),
    // propagates the parsing error.
    return std.fmt.parseInt(i64, input_line, 10);
}
