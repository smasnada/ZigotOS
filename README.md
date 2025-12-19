# General purpose
This is a hobby project for me to learn the basics about OS dev, to learn Zig and explore different engineering approaches. 

# Requirements
Install:
- zig >= 0.15.2
- qemu
- mtools

# Build the kernel
```
zig build build_iso
```

# Run the kernel in qemu
```
qemu-system-x86_64 -cdrom zig-out/isodir/ZigotOS.iso
```
