// GLFW3 Zig bindings - minimal for Vulkan integration
pub extern fn glfwInit() c_int;
pub extern fn glfwTerminate() void;
pub extern fn glfwWindowHint(hint: c_int, value: c_int) void;
pub extern fn glfwCreateWindow(width: c_int, height: c_int, title: [*:0]const u8, monitor: ?*anyopaque, share: ?*anyopaque) ?*GlfwWindow;
pub extern fn glfwDestroyWindow(window: ?*GlfwWindow) void;
pub extern fn glfwWindowShouldClose(window: ?*GlfwWindow) c_int;
pub extern fn glfwSetWindowShouldClose(window: ?*GlfwWindow, value: c_int) void;
pub extern fn glfwPollEvents() void;
pub extern fn glfwWaitEvents() void;
pub extern fn glfwGetFramebufferSize(window: ?*GlfwWindow, width: *c_int, height: *c_int) void;
pub extern fn glfwVulkanSupported() c_int;
pub extern fn glfwGetRequiredInstanceExtensions(count: *u32) [*]const [*:0]const u8;
pub extern fn glfwCreateWindowSurface(instance: *anyopaque, window: ?*GlfwWindow, allocator: ?*const anyopaque, surface: *u64) c_int;
pub extern fn glfwGetProcAddress(procname: [*:0]const u8) ?*anyopaque;
pub extern fn glfwShowWindow(window: ?*GlfwWindow) void;
pub extern fn glfwFocusWindow(window: ?*GlfwWindow) void;

pub const GlfwWindow = opaque {};

pub const GLFW_TRUE = 1;
pub const GLFW_FALSE = 0;
pub const GLFW_NO_API = 0;
pub const GLFW_CLIENT_API = 0x00022001;

