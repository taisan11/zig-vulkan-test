const std = @import("std");
const vk = @import("vulkan");

pub const Swapchain = struct {
    swapchain: vk.SwapchainKHR = .null_handle,
    extent: vk.Extent2D = .{ .width = 0, .height = 0 },
    format: vk.Format = .undefined,
    images: []vk.Image = undefined,
    image_views: []vk.ImageView = undefined,
    framebuffers: []vk.Framebuffer = undefined,
    allocator: std.mem.Allocator,

    pub fn init(
        allocator: std.mem.Allocator,
        physical_device: vk.PhysicalDevice,
        device: vk.Device,
        surface: vk.SurfaceKHR,
        window_width: u32,
        window_height: u32,
    ) !Swapchain {
        _ = physical_device;
        _ = device;
        _ = surface;
        
        return Swapchain{
            .allocator = allocator,
            .extent = .{
                .width = window_width,
                .height = window_height,
            },
        };
    }

    pub fn deinit(self: *Swapchain) void {
        if (self.images.len > 0) {
            self.allocator.free(self.images);
        }
        if (self.image_views.len > 0) {
            self.allocator.free(self.image_views);
        }
        if (self.framebuffers.len > 0) {
            self.allocator.free(self.framebuffers);
        }
    }
};
