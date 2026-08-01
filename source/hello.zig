// SPDX-License-Identifier: GPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Wakana Kisarazu <wakanakisarazu.work@gmail.com>
const std = @import("std");
const linux = std.os.linux;


/// Hello world message string
const MESSAGE: []const u8 = "Hello, world!\n";


pub fn main() void
{   
    // Write the message to `stdout`
    _ = linux.syscall3(.write, 1, @intFromPtr(MESSAGE.ptr), @as(u64, MESSAGE.len));
    
    // Exit with success
    _ = linux.syscall1(.exit, 0);
}