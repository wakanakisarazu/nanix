// SPDX-License-Identifier: GPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Wakana Kisarazu <wakanakisarazu.work@gmail.com>
const std = @import("std");
const builtin = std.builtin;
const Build = std.Build;



pub fn build(b: *Build) void
{
    const optimize: builtin.OptimizeMode = builtin.OptimizeMode.ReleaseSmall;
    const target: Build.ResolvedTarget = b.standardTargetOptions(.{ .default_target = .{ .cpu_arch = .x86_64, .os_tag = .linux, .abi = .gnu } });
    
    const init = b.addExecutable(.{
        .name = "init",
        .linkage = .static,
        .use_lld = true,
        .use_llvm = true,
        .root_module = b.createModule(.{
            .code_model = .small,
            .error_tracing = false,
            .fuzz = false,
            .link_libc = false,
            .link_libcpp = false,
            .no_builtin = true,
            .omit_frame_pointer = true,
            .optimize = optimize,
            .pic = false,
            .root_source_file = b.path("source/init.zig"),
            .single_threaded = true,
            .stack_check = false,
            .stack_protector = false,
            .strip = true,
            .target = target,
            .valgrind = false,
            .unwind_tables = .none,
        }),
    });

    // Prune every single fucking ELF header that isn't needed.
    // I think there is a few more I could remove, but i'm not sure.
    
    init.link_data_sections = true;
    init.link_eh_frame_hdr = false;
    init.link_emit_relocs = false;
    init.link_function_sections = true;
    init.link_gc_sections = true;
    init.link_z_relro = false;
    init.lto = .full;

    b.installArtifact(init);
}