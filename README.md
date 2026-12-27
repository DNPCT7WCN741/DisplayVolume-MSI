# 显示器音量 · DisplayVolume-MSI

在 Apple 芯片 Mac 上，用键盘音量键和菜单栏滑块调节 **MSI MAG 274U E16M** 的输出音量。支持静音、音量浮窗和登录时启动。

这是 [David Leora 的 Display Volume](https://github.com/davidleora/display-volume) 的中文改版，仅在默认音频输出名为 `MAG 274U E16M` 且设备没有可调音量时启用。切换到其他输出后，应用会停止处理声音并放行音量键。其他型号可以试用[原版](https://github.com/davidleora/display-volume)。

## 下载安装

**[下载 v1.0.0 DMG](https://github.com/DNPCT7WCN741/DisplayVolume-MSI/releases/download/v1.0.0/DisplayVolume-MSI-1.0.0-arm64.dmg)** · [查看版本说明与 SHA-256](https://github.com/DNPCT7WCN741/DisplayVolume-MSI/releases/tag/v1.0.0)

适用于 Apple 芯片 Mac、macOS 15 及以上版本和 MSI MAG 274U E16M。打开 DMG，将「显示器音量」拖到「应用程序」，推出镜像，再从「应用程序」启动。

此版本使用本地临时签名，未经 Apple 公证。macOS 可能会拦截首次打开。请先确认来源和文件校验值，再阅读 [Apple 关于未知开发者应用的说明](https://support.apple.com/zh-cn/guide/mac-help/mh40616/mac)。若不确定来源，请勿放行。也可以自行检查和编译源码。

## 从源码构建

需要 Apple 芯片 Mac、macOS 15 或更高版本，以及支持 Swift 6 的 Xcode 命令行工具。可用 `xcode-select --install` 安装命令行工具。

```sh
git clone https://github.com/DNPCT7WCN741/DisplayVolume-MSI.git
cd DisplayVolume-MSI
sh build.sh
```

也可以[下载源码 ZIP](https://github.com/DNPCT7WCN741/DisplayVolume-MSI/archive/refs/heads/main.zip)，解压后在项目目录中执行 `sh build.sh`。

脚本会运行核心测试、编译并在本机签名，最后打印生成的 `显示器音量.app` 路径。把它从临时目录移到「应用程序」后再打开。重新编译后，macOS 可能要求再次授权。

## 首次使用

1. 在「系统设置 → 声音 → 输出」中选择 **MAG 274U E16M**。
2. 打开「显示器音量」，允许系统音频录制。应用通过 Core Audio 在内存里实时调低声音，不保存或上传音频，也无需安装驱动。
3. 点击菜单栏新增的扬声器图标，拖动滑块或选择「静音」。首次启动音量为 50%。显示器的硬件音量不会改变，macOS 自带的滑块可能仍是灰色。
4. 要使用键盘音量键，在「隐私与安全性」的「设备控制和数据访问」或「辅助功能」中允许此应用控制电脑。按住 Shift 和 Option 再按音量键可以微调。

> **退出前请暂停播放。** 停用、退出或重新连接时，声音会恢复到未经软件衰减的音量，可能突然变大。

## 排查和卸载

- **没有声音**　检查系统音频录制权限，暂停播放后在菜单里点「重新连接」。
- **音量键无效**　检查上述控制电脑的权限，确认菜单中出现「键盘音量键已启用」。
- **卸载**　取消「登录时打开」，暂停播放并退出应用，在系统设置中撤销权限，再移除应用。

## 改动和许可

本版增加了中文菜单、指定输出设备检查、停止调音前的确认、重新连接按钮和音量参数的原子读写。偏好设置中的 `serviceStatus` 记录处理状态、音频回调状态、音量键状态及错误信息，不包含音频内容。

基于 [Display Volume](https://github.com/davidleora/display-volume) 修改，原作者 David Leora。沿用 [MIT 许可](LICENSE)。
