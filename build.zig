const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Fetch Vulkan-Headers for the vk.xml registry
    const vulkan_headers = b.dependency("vulkan_headers", .{});
    const registry = vulkan_headers.path("registry/vk.xml");

    // Get the vulkan-zig generator
    const vulkan_dep = b.dependency("vulkan", .{
        .registry = registry,
    });
    const vk_gen = vulkan_dep.artifact("vulkan-zig-generator");

    // Generate the vk.zig bindings
    const vk_generate_cmd = b.addRunArtifact(vk_gen);
    vk_generate_cmd.addFileArg(registry);
    const vk_zig_output = vk_generate_cmd.addOutputFileArg("vk.zig");

    // Create modules
    const vulkan_module = b.addModule("vulkan", .{
        .root_source_file = vk_zig_output,
    });

    const glfw_module = b.addModule("glfw", .{
        .root_source_file = b.path("src/glfw.zig"),
    });

    const graphics_context_module = b.addModule("graphics_context", .{
        .root_source_file = b.path("src/graphics_context.zig"),
        .imports = &.{
            .{ .name = "vulkan", .module = vulkan_module },
            .{ .name = "glfw", .module = glfw_module },
        },
    });

    const swapchain_module = b.addModule("swapchain", .{
        .root_source_file = b.path("src/swapchain.zig"),
        .imports = &.{
            .{ .name = "vulkan", .module = vulkan_module },
        },
    });

    const shader_module_module = b.addModule("shader_module", .{
        .root_source_file = b.path("src/shader_module.zig"),
        .imports = &.{
            .{ .name = "vulkan", .module = vulkan_module },
        },
    });

    const mod = b.addModule("zig_vulkan_test", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
    });

    const exe = b.addExecutable(.{
        .name = "zig_vulkan_test",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "zig_vulkan_test", .module = mod },
                .{ .name = "vulkan", .module = vulkan_module },
                .{ .name = "glfw", .module = glfw_module },
                .{ .name = "graphics_context", .module = graphics_context_module },
                .{ .name = "swapchain", .module = swapchain_module },
                .{ .name = "shader_module", .module = shader_module_module },
            },
        }),
    });

    // Link against Vulkan and GLFW libraries
    exe.linkSystemLibrary("vulkan");
    exe.linkSystemLibrary("glfw3");
    exe.linkLibC();

    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");
    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);
    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const mod_tests = b.addTest(.{
        .root_module = mod,
    });

    const run_mod_tests = b.addRunArtifact(mod_tests);

    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });

    const run_exe_tests = b.addRunArtifact(exe_tests);

    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_mod_tests.step);
    test_step.dependOn(&run_exe_tests.step);
}
