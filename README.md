# nanix



Nanix is an experiment in building the smallest *init-based* Linux userspace possible. 

**Smallest?** - Mhm, micro-tuning is acceptable. Strip every damn binary :3

  > Also remember to read `assets/README.txt`, esp if you can't compile yourself.

### Guidelines

Before we can make assumptions about who has the smallest Linux kernel, `/init`, shell
or system, we need to set guidelines, or rules, about what we are talking about here.
Otherwise, who's to say a 1KB kernel can't count as smallest Linux, *even if* it was 
compiled for some obscure architecture with tiny instruction widths?

##### For the binary files, they must be:

- Compiled for the `x86_64` architecture.
- Compatible with QEMU's `pc` machine type.
- Not be manually constructed or modified (e.g: Writing raw binary ELF files by hand).
- Not have been pre-processed/post-processed in such a way, like the above. Keep in mind
that tools like `elfutils`, `elfkickers`, `upx` are allowed.

##### For the Linux userland, it must be:

- Init-based: PID1 **must** be available. A kernel that boots and panics does **not**
no matter how small.
- Usable: Not usable in the sense of *"run firefox and play games"*, but in the sense
of *"we can type into a shell"*.


### Objectives

- Smallest Linux kernel that can:
    - Load.
    - Output to a VGA console.
    - Start PID1 (`/init` or similar).
    - Not crash *unless* `/init` is forcefully killed by the user.

- Smallest `/init` that can:
    - Load.
    - Keep the kernel alive.
    - Act as a shell.
    - Execute other commands, if any
    - Not crash *unless* `/init` is forcefully killed by the user.


### Non-objectives

- Become a mainline or well-regarded distro.
- Work on native hardware.
- Have networking, graphical environments, or alike.
- Run a browser, display server, Microsoft Office, etc.