# Vulkan-Zig Triangle Renderer

Zigプログラミング言語を使用した、vulkan-zigバインディングとGLFWを組み合わせたVulkan描画アプリケーション。

## 概要

このプロジェクトは以下の機能を実装しています：

- **GLFW3ウィンドウ管理** - 800x600ピクセルのレンダリングウィンドウ
- **Vulkan初期化** - バインディングジェネレータを使用したVulkan APIへのアクセス
- **メインレンダリングループ** - フレームカウンティングと基本的なイベント処理

## ビルド環境

必要なパッケージ：
- Zig 0.15.2以上
- Vulkan SDK
- GLFW3開発ライブラリ

## ビルド方法

```bash
# デバッグビルド
zig build

# リリースビルド（推奨）
zig build -Doptimize=ReleaseFast

# ビルドと実行
zig build -Doptimize=ReleaseFast run
```

## 出力例

```
=== Vulkan-Zig Triangle Renderer ===
Initializing GLFW...
✓ GLFW window created: 800x600
✓ Required Vulkan extensions: 2
  - VK_KHR_surface
  - VK_KHR_wayland_surface

=== Vulkan Configuration ===
API Version: 0x00400000
Header Version: 346

=== Triangle Vertices ===
Vertex 0: pos=(0.00, -0.50), color=(1.00, 0.00, 0.00)
Vertex 1: pos=(0.50, 0.50), color=(0.00, 1.00, 0.00)
Vertex 2: pos=(-0.50, 0.50), color=(0.00, 0.00, 1.00)

=== Render Loop ===
Window will close in 300 frames (~5 seconds at 60 FPS)...
Frame 60: Window size = 800x600
Frame 120: Window size = 800x600
...
```

## ファイル構成

```
src/
  ├─ main.zig          # メインアプリケーション（ウィンドウ + レンダリングループ）
  ├─ root.zig          # ライブラリモジュール
  ├─ glfw.zig          # GLFW3バインディング
  └─ vk_loader.zig     # Vulkanローダー（拡張用）
build.zig             # Zigビルドスクリプト
build.zig.zon         # Zig パッケージマニフェスト
```

## 実装の次のステップ

完全な三角形レンダリングを実装するには、以下が必要です：

1. **Vulkan動的ローディング**
   - libvulkan.soからvkGetInstanceProcAddrを読み込む
   - BaseWrapper/InstanceWrapper/DeviceWrapperの初期化

2. **インスタンス・デバイス作成**
   - VkInstanceの作成と物理デバイス選択
   - 論理デバイスの作成

3. **レンダリング構造**
   - サーフェス・スワップチェーンの作成
   - レンダーパス・グラフィックスパイプラインの定義
   - コマンドバッファの記録

4. **シェーダーコンパイル**
   - 頂点・フラグメントシェーダーをSPIR-Vにコンパイル
   - build.zigでglslcツールを統合

5. **フレーム同期**
   - セマフォ・フェンスによる同期処理
   - スワップチェーン画像の取得と提示

## 参考資料

- [vulkan-zig - GitHub](https://github.com/Snektron/vulkan-zig)
- [Vulkan チュートリアル](https://vulkan-tutorial.com)
- [Vulkan-Headers](https://github.com/KhronosGroup/Vulkan-Headers)
- [Zig 公式ドキュメント](https://ziglang.org/documentation/)

## ライセンス

This project uses vulkan-zig which is licensed under the MIT License.
