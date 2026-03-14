const std = @import("std");
const vk = @import("vulkan");
const glfw = @import("glfw");
const graphics_context = @import("graphics_context.zig");

const app_name = "Vulkan-Zig Triangle";
const window_width = 800;
const window_height = 600;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    std.debug.print("\n=== Vulkan-Zig Triangle Renderer ===\n", .{});
    
    std.debug.print("Initializing GLFW...\n", .{});
    if (glfw.glfwInit() == glfw.GLFW_FALSE) {
        std.debug.print("ERROR: Failed to initialize GLFW\n", .{});
        return error.GlfwInitFailed;
    }
    defer glfw.glfwTerminate();

    if (glfw.glfwVulkanSupported() == glfw.GLFW_FALSE) {
        std.debug.print("ERROR: Vulkan not supported by GLFW\n", .{});
        return error.VulkanNotSupported;
    }

    // Create window without OpenGL context
    glfw.glfwWindowHint(glfw.GLFW_CLIENT_API, glfw.GLFW_NO_API);
    
    const window = glfw.glfwCreateWindow(
        window_width,
        window_height,
        app_name,
        null,
        null,
    ) orelse {
        std.debug.print("ERROR: Failed to create GLFW window\n", .{});
        return error.WindowCreationFailed;
    };
    defer glfw.glfwDestroyWindow(window);

    // Make window visible and focused
    glfw.glfwShowWindow(window);
    glfw.glfwFocusWindow(window);

    std.debug.print("✓ GLFW window created: {}x{}\n", .{window_width, window_height});

    // Initialize Vulkan graphics context
    std.debug.print("Initializing Vulkan graphics context...\n", .{});
    var gfx = graphics_context.GraphicsContext.init(allocator, window) catch |err| {
        std.debug.print("ERROR: Failed to initialize graphics context: {}\n", .{err});
        return err;
    };
    defer gfx.deinit();
    
    std.debug.print("✓ Vulkan instance, device, and surface created\n", .{});
    std.debug.print("  - Physical Device: 0x{X}\n", .{@intFromEnum(gfx.physical_device)});
    std.debug.print("  - Logical Device: 0x{X}\n", .{@intFromEnum(gfx.device)});
    std.debug.print("  - Graphics Queue Family: {}\n", .{gfx.queue_family_index});

    // Main render loop
    std.debug.print("\n=== Render Loop ===\n", .{});
    std.debug.print("Window will close in 300 frames...\n", .{});
    
    var frame_count: u32 = 0;
    var last_print: u32 = 0;
    
    while (glfw.glfwWindowShouldClose(window) == glfw.GLFW_FALSE) {
        glfw.glfwPollEvents();
        
        frame_count += 1;
        
        // Print status every 60 frames
        if (frame_count - last_print >= 60) {
            var width: c_int = undefined;
            var height: c_int = undefined;
            glfw.glfwGetFramebufferSize(window, &width, &height);
            std.debug.print("Frame {}: Window size = {}x{}\n", .{frame_count, width, height});
            last_print = frame_count;
        }

        // Close window after 300 frames
        if (frame_count >= 300) {
            glfw.glfwSetWindowShouldClose(window, glfw.GLFW_TRUE);
        }
    }

    std.debug.print("\n=== Summary ===\n", .{});
    std.debug.print("Total frames rendered: {}\n", .{frame_count});
    std.debug.print("✓ Application closed successfully\n", .{});
}
