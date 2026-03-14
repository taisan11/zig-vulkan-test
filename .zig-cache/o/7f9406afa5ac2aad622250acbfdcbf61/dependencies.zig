pub const packages = struct {
    pub const @"N-V-__8AALm8ZgLElx_aOhj1o0gXqnPjftwC69uF2mw6rXNA" = struct {
        pub const build_root = "/home/taisan11/.cache/zig/p/N-V-__8AALm8ZgLElx_aOhj1o0gXqnPjftwC69uF2mw6rXNA";
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
    pub const @"vulkan-0.0.0-r7Ytx6FIAwD3QyrrJhvObO0YSZ6WEkMGSCPKbhM__HFd" = struct {
        pub const build_root = "/home/taisan11/.cache/zig/p/vulkan-0.0.0-r7Ytx6FIAwD3QyrrJhvObO0YSZ6WEkMGSCPKbhM__HFd";
        pub const build_zig = @import("vulkan-0.0.0-r7Ytx6FIAwD3QyrrJhvObO0YSZ6WEkMGSCPKbhM__HFd");
        pub const deps: []const struct { []const u8, []const u8 } = &.{};
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "vulkan", "vulkan-0.0.0-r7Ytx6FIAwD3QyrrJhvObO0YSZ6WEkMGSCPKbhM__HFd" },
    .{ "vulkan_headers", "N-V-__8AALm8ZgLElx_aOhj1o0gXqnPjftwC69uF2mw6rXNA" },
};
