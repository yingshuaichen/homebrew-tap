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
```

## 升级

```bash
brew update && brew upgrade aero-ios aero-harmony aero-android aerotest
```
