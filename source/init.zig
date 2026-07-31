// SPDX-License-Identifier: GPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Wakana Kisarazu <wakanakisarazu.work@gmail.com>
const std = @import("std");
const linux = std.os.linux;


/// The Nanix init prompt
const PROMPT: []const u8 = "nanix:% ";


pub fn main() void
{   
    // 32 byte buffer to store our input
    var input: [32]u8 = undefined;

    // Infinite loop
    while (true) {

        // Write the prompt to `stdout`
        _ = linux.syscall3(.write, 1, @intFromPtr(PROMPT.ptr), @as(u64, PROMPT.len));

        // Read from `stdin` to the buffer and store the bytes read
        const bytesRead = linux.syscall3(.read, 0, @intFromPtr(&input), @as(u64, input.len));

        // Check buffer length to make sure terminal doesn't duplicate text
        if (bytesRead > input.len) _ = linux.syscall1(.exit, 126);

        // Replace the newline (`\n`) at the end of the buffer with a null (`\0`)
        input[bytesRead - 1] = 0;


        // Fork ourselves and store the result
        const forkResult = linux.syscall0(.fork);

        // Check result to see if we are in the child or parent
        if (forkResult == 0) {

            // `execve` into the program if we are the child
            // TODO: Add `argv` and `envp` although it is null-able
            _ = linux.syscall3(.execve, @intFromPtr(&input), 0, 0);

            // If we have reached here, `execve` failed and we shouldn't be here
            _ = linux.syscall1(.exit, 127);
        } else {

            // Variable to store `wait4` status
            var status: i32 = undefined;

            // We wait for the child to exit
            // TODO: We wait for any child now, but we need to wait for ours only
            _ = linux.syscall3(.wait4, forkResult, @intFromPtr(&status), 0);
        }
    }

    // We shouldn't reach here so kill ourselves if we do :3
    linux.syscall1(.exit, 1);
}