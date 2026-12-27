# AeroTest 官方 Homebrew Tap

**AeroTest** 与 **Aero 开源移动底层控制引擎三叉戟**（`aero-ios`、`aero-harmony`、`aero-android`）的官方 Homebrew 仓库。

[**`English`**](./README.md)

## 安装

```bash
brew tap yingshuaichen/tap

# 三端一体完整工作台（Android + iOS + HarmonyOS NEXT）
brew install yingshuaichen/tap/aerotest

# 独立开源底层控制引擎（纯 Go 单文件 + 内置 MCP）
brew install yingshuaichen/tap/aero-ios
brew install yingshuaichen/tap/aero-harmony
brew install yingshuaichen/tap/aero-android

# Bary 三档原生 Rust 3D / CAD / 电影级路径追踪渲染引擎 (v2.5.0)
brew install yingshuaichen/tap/bary-lite   # 849 KiB 无 GPU 纯 CPU 路径追踪 + STEP/SVG + 精简 MCP
brew install yingshuaichen/tap/bary        # 3.67 MiB Metal/Vulkan GPU 路径追踪 + ReSTIR DI + MCP
brew install yingshuaichen/tap/bary-pro    # GPU 路径追踪 + 内置 Intel OIDN 2.5.1 AI 降噪器
```

## 升级

```bash
brew update && brew upgrade aero-ios aero-harmony aero-android aerotest bary bary-lite bary-pro
```
