I've included the binaries for people who cannot build the Zig executables.

Compiled on: 
    --> Linux EDEIC 6.6.144-gentoo-EDEIC #17 SMP Wed Jul 29 16:35:19 BST 2026
    --> x86_64 Intel(R) Core(TM) i5-4690K CPU @ 3.50GHz GenuineIntel GNU/Linux
    --> Zig 0.16.0
    --> LLVM 22.1.8 DEBUG build
    --> LLD 22.1.8

To build with full optimizations and minimal size, you need:

- Zig 0.16.0 with LLVM extensions
- elfutils (for strip -s, objcopy, etc)
- elfkickers (for sstrip -z)

Run something like:

1. cd <project-directory>
2. zig build
3. strip -s zig-out/bin/<program> (may be optional as Zig already does this)
4. sstrip -z zig-out/bin/<program>
5. file zig-out/bin/<program>
6. ls -lah zig-out/bin/<program>
7. ./zig-out/bin/<program>

The two programs are:

- nanix-hello
- nanix-shell
