const std = @import("std");

pub fn main() !void {
    std.debug.print("Batman!\n", .{});
}

test "Batman test" {
    try std.testing.expect(std.mem.eql(u8, "Batman", "Batman"));
}
