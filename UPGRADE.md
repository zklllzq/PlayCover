# 升级说明 | Upgrade notes

产品名对照 | Product names

| 英文 English | 简体中文 | 繁體中文 |
| --- | --- | --- |
| PlayCover | 游匣 | 遊匣 |
| PlayTools | 游戏工具 | 遊戲工具 |
| KeyCover | 密钥套 | 密鑰套 |
| PlayChain | 游戏链 | 遊戲鏈 |

界面语言跟随系统。系统为简体中文时显示简体名，为繁体中文时显示繁体名，为英文时显示英文名。

The interface follows the system language. Simplified Chinese, Traditional Chinese, and English each show the name in that language.

## 4.0.0.02 (40002)

**简体中文**

- 每个应用可以单独设置滚轮速度。默认值 4，和以前写死的速度一样。
- 分辨率可以选「智能自适应」。「SDK 偏移」在这个模式和「可调整大小」下可用。这两种模式都不会再写入全屏声明。
- 声明了相机的应用可以设置旋转，以及前置、后置镜像。
- 可以在地图上为每个应用选一个位置。开关关掉时，应用看到的是这台 Mac 的位置。
- 可以告诉应用设备处于高性能、低电量，或跟系统。默认仍是高性能，也就是以前的行为。
- 可以在应用角落显示帧数。
- 启动已安装的应用时，不再等待 IPA 来源列表刷新。
- 沙盒里的应用可以读取语言数据、字体别名和时区符号链接。

**English**

- Each app can set scroll-wheel speed. The default, 4, matches the previous fixed speed.
- Resolution can be Smart Auto-Adapt. SDK Shift is available for that mode and for a resizable window. The full-screen override stays off while either mode is selected.
- Apps that declare a camera can set rotation and front or rear mirroring.
- A per-app location can be chosen on a map. While that switch is off, the app sees this Mac's location.
- Each app can be told the device is at high performance, in Low Power Mode, or following the system. The default remains high performance, which is the previous behavior.
- An optional frame-rate readout can be shown in the corner of an app.
- Launching an installed app no longer waits for IPA sources to refresh.
- Sandboxed apps can read locale data, font aliases, and the timezone symlinks.

## 4.0.0 (40001)

**简体中文**

- 新应用的 Discord 社区开关默认关闭。已经保存为打开的应用保持打开。每次启动该应用时都会重建链接。
- 每个应用和游匣自己的设置都分成常用、兼容、账号。IPA 来源留在常用。
- 来源链接可以添加、删除和重新拉取。删除和重新拉取不再打开添加来源的表单。
- 应用详情显示真实快捷方式路径，以应用名和 `.app` 结尾。
- 即使没安装 Sideloadly，导出给它的文件仍会写出来，并给出说明。
- 拒绝 32 位安装包。游匣不会下载或启动 32 位运行器。64 位安装包仍走原来的转换。

**English**

- New apps start with Discord activity off. Apps that already saved the switch as on stay on. The link is rebuilt each time that app launches.
- Settings are grouped into Common, Compatibility, and Account, both for each app and for PlayCover itself. IPA sources stay in Common.
- Source links can add, remove, and refresh a source. Remove and refresh no longer open the add-source sheet.
- App details show the real shortcut path, ending in the app name and `.app`.
- Exporting for Sideloadly still writes the file if Sideloadly is not installed, and shows a message.
- 32-bit packages are refused. PlayCover does not download or start a 32-bit runner. 64-bit packages keep the existing conversion.
