const std = @import("std");
const expect = std.testing.expect;

const GDT_SIZE = 32;

const PriviledgeLevel = enum(u2) {
    kernel = 0,
    user = 3,
};

const DescriptorType = enum(u1) {
    system,
    code_data,
};

const SegmentDescriptorType = enum(u1) {
    data,
    code,
};

const SegmentDirection = enum(u1) { 
    up, 
    down, 
};

const SegmentDescriptor = packed struct(u64) {
    limit1: u16,
    base1: u24,
    access_bit: u1,
    rw_bit: u1,
    direction_conform_bit: u1,
    exec_bit: SegmentDescriptorType,
    system_flag: u1,
    dpl: PriviledgeLevel,
    present: u1,
    limit2: u4,
    flags: SegmentDescriptorFlags,
    base2: u8,
};

const SegmentDescriptorFlags = packed struct(u4) {
    reserved: u1,
    long_mode: u1,
    size: u1,
    granularity: u1,
};

inline fn createSegDesc(base: u32, limit: u20, priviledgeLevel: PriviledgeLevel, segType: SegmentDescriptorType) *SegmentDescriptor {
    return &SegmentDescriptor{
        .base1 = base & 0xFFFFFF,
        .base2 = base >> 24,
        .limit1 = limit & 0xFFFF,
        .limit2 = limit >> 16,
        .access_bit = 0x1,
        .rw_bit = 0x1, // TODO: needed?
        .direction_conform_bit = 0x0,
        .exec_bit = segType,
        .system_flag = 0x1,
        .dpl = priviledgeLevel,
        .present = 0x1,
        .flags = SegmentDescriptorFlags{
            .long_mode = 0x0,
            .size = 0x1,
            .granularity = 0x1,
        },
    };
}

const TableIndicator = enum(u1) {
    GDT,
    LDT,
};

const SegmentSelector = packed struct {
    index: u13,
    ti: TableIndicator,
    rpl: u2,
};

var gdt = [GDT_SIZE]SegmentDescriptor;

fn init() void {
    // Long mode GDT set-up
    @memset(std.mem.asBytes(&gdt), 0);
    gdt[1] = comptime createSegDesc(0, 0x000FFFFF, PriviledgeLevel.kernel, SegmentDescriptorType.code); // Kernel code
    gdt[2] = comptime createSegDesc(0, 0x000FFFFF, PriviledgeLevel.kernel, SegmentDescriptorType.data); // Kernel data
    gdt[3] = comptime createSegDesc(0, 0x000FFFFF, PriviledgeLevel.user, SegmentDescriptorType.code); // User-space code
    gdt[4] = comptime createSegDesc(0, 0x000FFFFF, PriviledgeLevel.user, SegmentDescriptorType.data); // User-space data
    // Task state

    asm volatile (
        \\ cli
    );
}

// fn setExecutableBit() {

// }

test "kernel code segment creation" {
    // const seg: SegmentDescriptor = SegmentDescriptor{};
    // seg.segtype
    try expect(true);
}
