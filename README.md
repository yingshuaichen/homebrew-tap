# AeroTest Homebrew Tap

Official Homebrew tap for **AeroTest** and the **Aero Open-Source Mobile Control Engines** (`aero-ios`, `aero-harmony`, `aero-android`).

[**`简体中文`**](./README.zh-CN.md)

## Install

```bash
brew tap yingshuaichen/tap

# Full 3-platform Studio (Android + iOS + HarmonyOS NEXT)
brew install yingshuaichen/tap/aerotest

# Standalone Open-Source Engines (Single-file Go + MCP)
brew install yingshuaichen/tap/aero-ios
brew install yingshuaichen/tap/aero-harmony
brew install yingshuaichen/tap/aero-android

# Bary 3-Tier Rust 3D / CAD / Cinema Path-Tracing Engine (v2.5.0)
brew install yingshuaichen/tap/bary-lite   # 849 KiB zero-GPU CPU path tracer + STEP/SVG + Slim MCP
brew install yingshuaichen/tap/bary        # 3.67 MiB Metal/Vulkan GPU path tracer + ReSTIR DI + MCP
brew install yingshuaichen/tap/bary-pro    # GPU path tracer + bundled Intel OIDN 2.5.1 denoiser
```

## Upgrade

```bash
brew update && brew upgrade aero-ios aero-harmony aero-android aerotest bary bary-lite bary-pro
```
