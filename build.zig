// SPDX-License-Identifier: GPL-3.0-or-later
// SPDX-FileCopyrightText: 2026 Wakana Kisarazu <wakanakisarazu.work@gmail.com>
const std = @import("std");
const builtin = std.builtin;
const Build = std.Build;



pub fn build(b: *Build) void
{
    const optimize: builtin.OptimizeMode = builtin.OptimizeMode.ReleaseSmall;
    const target: Build.ResolvedTarget = b.standardTargetOptions(.{ .default_target = .{ .cpu_arch = .x86_64, .os_tag = .linux, .abi = .gnu } });
    
    const hello = b.addExecutable(.{
        .name = "nanix-hello",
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
            .red_zone = false,
            .root_source_file = b.path("source/hello.zig"),
            .single_threaded = true,
            .stack_check = false,
            .stack_protector = false,
            .strip = true,
            .target = target,
            .unwind_tables = .none,
            .valgrind = false,
        }),
        .linkage = .static,
        .use_lld = true,
        .use_llvm = true,
    });

    const shell = b.addExecutable(.{
        .name = "nanix-shell",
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
            .red_zone = false,
            .root_source_file = b.path("source/shell.zig"),
            .single_threaded = true,
            .stack_check = false,
            .stack_protector = false,
            .strip = true,
            .target = target,
            .unwind_tables = .none,
            .valgrind = false,
        }),
        .linkage = .static,
        .use_lld = true,
        .use_llvm = true,
    });

    hello.bundle_compiler_rt = false;
    hello.bundle_ubsan_rt = false;
    hello.compress_debug_sections = .zstd;
    hello.dead_strip_dylibs = true;
    hello.discard_local_symbols = true;
    hello.link_data_sections = true;
    hello.link_eh_frame_hdr = false;
    hello.link_emit_relocs = false;
    hello.link_function_sections = true;
    hello.link_gc_sections = true;
    hello.link_z_defs = false;
    hello.link_z_lazy = true;
    hello.link_z_notext = true;
    hello.link_z_relro = false;
    //hello.linker_script = b.path("source/hello.ld");
    hello.lto = .full;
    hello.pie = false;

    shell.bundle_compiler_rt = false;
    shell.bundle_ubsan_rt = false;
    shell.compress_debug_sections = .zstd;
    shell.dead_strip_dylibs = true;
    shell.discard_local_symbols = true;
    shell.link_data_sections = true;
    shell.link_eh_frame_hdr = false;
    shell.link_emit_relocs = false;
    shell.link_function_sections = true;
    shell.link_gc_sections = true;
    shell.link_z_defs = false;
    shell.link_z_lazy = true;
    shell.link_z_notext = true;
    shell.link_z_relro = false;
    //shell.linker_script = b.path("source/shell.ld");
    shell.lto = .full;
    shell.pie = false;

    b.installArtifact(hello);
    b.installArtifact(shell);
}