# Vulkan-Zig完全実装ガイド

## 現在の状態

- GLFW3ウィンドウ作成: ✓
- Vulkan-Zigバインディング: ✓
- ウィンドウイベント処理: ✓
- **実際のVulkan描画: ✗** ← これが必要

## なぜウィンドウが見えないのか

Waylandでは、ウィンドウにバッファ（描画内容）がないと表示されません。

## 実装に必要な手順

### 1. 動的Vulkanローディング

```zig
const PFN_vkGetInstanceProcAddr = ?*const fn (
    instance: vk.Instance, 
    pName: [*:0]const u8
) callconv(.C) vk.PfnVoidFunction;

// libvulkan.so.1から関数ポインタを取得
var lib = try std.DynLib.open("libvulkan.so.1");
const vkGetInstanceProcAddr = lib.lookup(PFN_vkGetInstanceProcAddr, "vkGetInstanceProcAddr");
```

### 2. BaseWrapper初期化

```zig
const vkb = try vk.BaseWrapper.load(@as(PFN_vkGetInstanceProcAddr, vkGetInstanceProcAddr));
```

### 3. インスタンス作成

```zig
const app_info = vk.ApplicationInfo{
    .p_application_name = "Triangle",
    .application_version = vk.makeApiVersion(0, 1, 0, 0),
    .api_version = vk.API_VERSION_1_0,
};

var ext_count: u32 = 0;
const extensions = glfw.glfwGetRequiredInstanceExtensions(&ext_count);

const create_info = vk.InstanceCreateInfo{
    .p_application_info = &app_info,
    .enabled_extension_count = ext_count,
    .pp_enabled_extension_names = extensions,
};

const instance = try vkb.createInstance(create_info, null);
```

### 4. 物理デバイス選択

```zig
var device_count: u32 = 0;
_ = try vki.enumeratePhysicalDevices(instance, &device_count, null);

var devices = try allocator.alloc(vk.PhysicalDevice, device_count);
_ = try vki.enumeratePhysicalDevices(instance, &device_count, devices.ptr);

const physical_device = devices[0];
```

### 5. サーフェス作成

```zig
var surface: vk.SurfaceKHR = undefined;
const res = glfw.glfwCreateWindowSurface(
    @ptrCast(&instance),
    window,
    null,
    @ptrCast(&surface)
);
```

### 6. 論理デバイス作成

```zig
const queue_priority: f32 = 1.0;
const queue_ci = vk.DeviceQueueCreateInfo{
    .queueFamilyIndex = graphics_family,
    .queueCount = 1,
    .pQueuePriorities = &queue_priority,
};

const device_ci = vk.DeviceCreateInfo{
    .queueCreateInfoCount = 1,
    .pQueueCreateInfos = &queue_ci,
};

const device = try vkd.createDevice(physical_device, device_ci, null);
```

### 7. スワップチェーン作成

```zig
const swapchain_ci = vk.SwapchainCreateInfoKHR{
    .surface = surface,
    .minImageCount = image_count,
    .imageFormat = format,
    .imageExtent = extent,
    .presentMode = present_mode,
};
```

### 8. レンダーパス + パイプライン

```zig
// レンダーパスの作成
// グラフィックスパイプラインの作成
// シェーダーモジュールの作成
```

### 9. フレームバッファ作成

```zig
// スワップチェーンイメージごとにフレームバッファを作成
```

### 10. コマンドバッファ記録

```zig
// ビギン
// レンダーパス開始
// パイプラインバインド
// 頂点バッファバインド
// ドロー
// レンダーパス終了
// エンド
```

### 11. メインループ

```zig
while !should_close {
    image_index = acquire_image()
    submit_commands(command_buffers[image_index])
    present_image(image_index)
}
```

## 参考

- https://github.com/Snektron/vulkan-zig/blob/master/examples/triangle.zig
- https://vulkan-tutorial.com/
