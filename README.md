# 达妮娅 · 泡影视阈 — ChatGPT/Codex 桌面美化包

> **这是一次使用 OpenAI Codex 完成桌面端主题设计、脚本适配、调试与打包的尝试之作。**
>
> 本项目为非官方、非商业的同人美化项目，与 OpenAI、库洛游戏及《鸣潮》官方无隶属或合作关系。

这是一套面向 Windows 版 ChatGPT/Codex 桌面端的达妮娅主题，包含两种使用方式：

1. **官方配色主题**：只更换颜色与字体，稳定、安全，不加载角色壁纸。
2. **完整角色皮肤**：加载 16:9 达妮娅壁纸、毛玻璃界面与氛围层，支持托盘切换和一键恢复。

> 推荐先使用官方主题。如果你确认需要参考图那种“角色壁纸铺满窗口”的效果，再安装完整皮肤。

![达妮娅主题效果预览](preview/Denia-Codex-Theme-preview.png)

## 直接下载

- [Windows 完整安装包 v1.2](release/Denia-Codex-Theme-v1.2-Windows.zip)
- [达妮娅风格 Windows 图标](icons/Denia-ChatGPT.ico)
- [图标 PNG 预览](icons/Denia-ChatGPT.png)

下载 ZIP 并解压后，进入 `full-skin-windows`，双击 `Install-Denia-Theme.cmd` 即可开始安装。建议先阅读下方的兼容性与安全说明。

## 方案一：导入官方配色主题

1. 打开桌面端，按 `Ctrl + ,` 进入设置。
2. 打开 **Appearance / 外观**。
3. 进入深色主题的导入入口。
4. 打开 `official-theme/Denia-Bubble-Vision.codex-theme.txt`，复制整行 `codex-theme-v1:...` 内容并导入。

这一方案只使用桌面端内置主题能力，不需要脚本、Node.js 或调试端口。

## 方案二：安装完整角色皮肤（Windows）

### 前置条件

- Microsoft Store 安装的官方 `OpenAI.Codex` / ChatGPT Codex 桌面端。
- Node.js 22 或更高版本；在 PowerShell 中运行 `node --version` 可看到版本。
- Windows PowerShell 5.1 或更高版本。

### 安装

1. 完全退出 ChatGPT/Codex 桌面端。
2. 进入 `full-skin-windows` 文件夹。
3. 双击 `Install-Denia-Theme.cmd`。

如果你希望手动执行，则在文件夹空白处按住 Shift 点击右键，选择“在此处打开 PowerShell 窗口”，然后运行：

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-dream-skin.ps1
   ```

4. 安装完成后，从桌面上的 **Codex Dream Skin** 快捷方式启动。

`ExecutionPolicy Bypass` 只作用于这一次安装进程；日常快捷方式使用 `RemoteSigned`。完整皮肤通过本机回环 CDP 注入，不修改 `WindowsApps`、`app.asar` 或官方签名。

如果现有 `~/.codex/config.toml` 使用三引号多行字符串，安装器会逐字节保留该文件并跳过可选的原生底色预设。角色壁纸、楷体界面和运行时皮肤仍会正常安装；恢复入口也不会尝试改写该配置。

### 验证

启动皮肤后，在 `full-skin-windows` 文件夹中运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-dream-skin.ps1 `
  -ScreenshotPath "$env:TEMP\denia-codex-skin.png"
```

验证完成后，请打开截图检查：侧栏文字、聊天内容、输入框和代码 diff 是否清晰。

如果出现 `No verified Codex CDP endpoint is active on loopback port 9335`，说明当前不是从 **Codex Dream Skin** 快捷方式启动，或者普通桌面端仍在后台运行。请完全退出桌面端，再从该快捷方式启动，等待界面加载完成后重新验证。

### 恢复官方外观

可以直接使用桌面上的 **Codex Dream Skin - Restore** 快捷方式，或运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\restore-dream-skin.ps1 `
  -RestoreBaseTheme -PromptRestart
```

如需同时删除皮肤创建的快捷方式，在命令末尾加上 `-Uninstall`。

## 壁纸

- `wallpaper/Denia-Bubble-Vision-2560x1440.jpg`：已标准化的 16:9 皮肤壁纸。
- `wallpaper/Denia-Bubble-Vision-original.png`：图像生成器原始输出。
- `preview/Denia-Codex-Theme-preview.png`：效果示意图，只用于预览，不要作为壁纸导入。

壁纸已专门为桌面端布局留出左侧与中部安全区；不要把带界面截图当作背景导入。

## 图标

- `icons/Denia-ChatGPT.ico`：适用于 Windows 快捷方式，包含多种常用尺寸。
- `icons/Denia-ChatGPT.png`：图标预览及其他用途。

Windows 中可以右键快捷方式，进入“属性 → 更改图标”，选择 `.ico` 文件。图标文件确定后不要随意移动，否则快捷方式可能失去图标。

## 兼容性与安全说明

- 完整皮肤是非官方扩展，桌面端更新后可能需要重新运行安装脚本。
- CDP 仅绑定 `127.0.0.1`，但开启皮肤时仍不要运行来源不明的本机程序。
- 完整皮肤不会写入 API Key、Base URL、模型供应商配置，也不会更改聊天记录、插件、宠物或登录状态。
- 皮肤运行时请从 **Codex Dream Skin** 快捷方式启动；普通桌面端快捷方式不会打开皮肤调试会话。

## 设计信息

- 主题：达妮娅 · 泡影视阈
- 主色：珍珠粉、薰衣草蓝、深梅灰
- 强调色：红手套与蓝色晶体
- 字体：界面使用楷体 `KaiTi`，代码与终端使用 Cascadia Code / JetBrains Mono
- 壁纸：本次为该主题生成的原创衍生插画

完整皮肤运行框架基于开源项目 `Fei-Away/Codex-Dream-Skin`，按其 MIT 许可使用；原许可文件已随包附带。角色及《鸣潮》相关权利归其权利人所有，本包仅供个人非商业美化使用。

更多素材与权利说明见 [ASSET-NOTICE.md](ASSET-NOTICE.md)。
