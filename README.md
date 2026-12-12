<div id="top"></div>

‎<h1 align="center">[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![GPLv3 License][license-shield]][license-url]
[![Weblate](https://img.shields.io/weblate/progress/playcover?style=for-the-badge)](https://hosted.weblate.org/projects/playcover/playcover/)
</h1>



<!-- PROJECT LOGO -->
<br />
<div align="center">
  <a href="https://github.com/PlayCover/PlayCover">
    <img src="images/logo.png" alt="Logo" width="80" height="80">
  </a>

  <h3 align="center">游匣 PlayCover</h3>

  <p align="center">
    在 Apple 芯片的 Mac 上，用鼠标、键盘和手柄运行 iOS 应用和游戏。<br />
    Run iOS apps and games on Apple Silicon Macs with mouse, keyboard and controller support.
    <br />
    <br />
    <a href="https://playcover.github.io/PlayBook">文档 Documentation</a>
    ·
    <a href="https://discord.gg/RNCHsQHr3S">Discord 社区</a>
    ·
    <a href="https://playcover.io/">网站 Website</a>
  </p>
</div>

<!-- ABOUT THE PROJECT -->
## 关于本项目 | About The Project

**简体中文**

游匣让你在搭载 Apple 芯片、系统为 macOS 15.0 或更新版本的设备上运行 iOS 应用和游戏。它把应用包进一个模仿 iPad 的壳里，因此可以原生运行，性能也很好。

4.0.0.02（40002）为每个应用增加了滚轮速度、带 SDK 偏移的智能自适应、相机旋转和镜像、地图选点、向应用报告的电源状态，以及可选的帧数显示。设置仍分成常用、兼容、账号。新导入应用的 Discord 社区默认关闭。64 位安装包仍走原来的转换。32 位安装包会被拒绝。

游匣还可以把触摸操作映射到键盘。这是 Sideloadly 这类侧载方式做不到的。映射包括移动、视角、左右键和单个按键，做法接近常见安卓模拟器的键位系统。

它最初用来在 Apple 芯片设备上运行《原神》，现在也能运行很多其他应用。不是每个游戏都支持，有些会有问题。

产品名：游匣（PlayCover）、游戏工具（PlayTools）、密钥套（KeyCover）、游戏链（PlayChain）。界面跟随系统语言，在英文、简体中文、繁体中文之间切换。

游戏工具的源码在仓库里的 `PlayTools/`，编好的库在 `ThirdParty/PlayTools/`。克隆后用 Xcode 打开即可编译安装，不需要再单独下载游戏工具。游戏工具以 AGPL-3.0 授权，游匣本身以 GPL-3.0 授权。

翻译协作见 [Weblate](https://hosted.weblate.org/projects/playcover/)。

**English**

Welcome to PlayCover! This software is all about allowing you to run iOS apps and games on Apple Silicon devices running macOS 15.0 or newer.

PlayCover works by putting applications through a wrapper which imitates an iPad. This allows the apps to run natively and perform very well.

Version 4.0.0.02 (40002) adds per-app scroll-wheel speed, Smart Auto-Adapt with SDK Shift, camera rotation and mirroring, a map for a spoofed location, a power report for the app, and an optional frame-rate readout. Settings stay grouped into Common, Compatibility, and Account. Discord activity stays off for newly imported apps. 64-bit packages keep the existing conversion. 32-bit packages are refused.

PlayCover also allows you to map custom touch controls to keyboard, which is not possible in alternative sideloading methods such as Sideloadly.

These controls include all the essentials, from WASD, camera movement, left and right clicks, and individual keymapping, similar to a popular Android emulator’s keymapping system called Bluestacks.

This software was originally designed to run Genshin Impact on your Apple Silicon device, but it can now run a wide range of applications. Unfortunately, not all games are supported, and some may have bugs.

Product names: PlayCover, PlayTools, KeyCover, and PlayChain. The interface follows the system language and switches among English, Simplified Chinese, and Traditional Chinese.

PlayTools source is in `PlayTools/`, and the built library is in `ThirdParty/PlayTools/`. After cloning, open the project in Xcode to build and install; PlayTools does not have to be downloaded separately. PlayTools is under AGPL-3.0. PlayCover itself remains GPL-3.0.

Localisations handled in [Weblate](https://hosted.weblate.org/projects/playcover/).

![Fancy logo](./images/dark.png#gh-dark-mode-only)
![Fancy logo](./images/light.png#gh-light-mode-only)

<p align="right"><a href="#top">⬆️ Back to top️</a></p>

<!-- LICENSE -->
## 许可 | License

**简体中文**

游匣本体以 GNU GPL-3.0 发布，全文在仓库根目录的 `LICENSE`。

游戏工具的源码在 `PlayTools/`，以 GNU AGPL-3.0 发布，全文在 `PlayTools/LICENSE`。编好的库在 `ThirdParty/PlayTools/`。GPL-3.0 第 13 条允许把 GPL 程序和 AGPL 程序放在一起发布。放在一起之后，AGPL-3.0 第 13 条的网络交互条款适用于这个组合。

`PlayCover/GuestUIKit/` 是本仓库自己的源码，随游匣按 GPL-3.0 发布，没有单独的许可。

**English**

PlayCover itself is released under the GNU GPL-3.0. The full text is `LICENSE` at the repository root.

PlayTools source is in `PlayTools/` and is released under the GNU AGPL-3.0. The full text is `PlayTools/LICENSE`. The built library is in `ThirdParty/PlayTools/`. GPL-3.0 section 13 allows conveying a GPL program together with an AGPL program. Once combined, the network-interaction terms in AGPL-3.0 section 13 apply to that combination.

`PlayCover/GuestUIKit/` is source in this repository. It is part of PlayCover and is covered by the GPL-3.0. It does not have a separate license.

<!-- ACKNOWLEDGMENTS -->
## 使用的库 | Libraries Used

**简体中文**

下面按当前工程实际链接的包，以及仓库里已经拷进来的源码来写。Swift 包的版本以 `PlayCover.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved` 为准。

游匣应用目标直接链接：

* [Injection](https://github.com/paradiseduo/inject) 1.2.1，GPL-3.0。用来往可执行文件写入加载命令。同一仓库里的命令行工具 `inject` 还依赖 [swift-argument-parser](https://github.com/apple/swift-argument-parser) 1.8.2（Apache-2.0）。应用链接的是库 `Injection`，不包含那个命令行工具。`Package.resolved` 仍会记下 argument-parser。
* [DownloadManager](https://github.com/shapedbyiris/download-manager) 0.1.0，MIT。用来下载安装包。
* [DataCache](https://github.com/huynguyencong/DataCache) 1.7.0，MIT。用来做本地缓存。
* [CachedAsyncImage](https://github.com/bullinnyc/CachedAsyncImage) 2.6.0，MIT。用来显示缓存过的网络图片。
* [Sparkle](https://github.com/sparkle-project/Sparkle) 2.10.1。主体是 MIT 许可；同一份 `LICENSE` 里的 bsdiff 片段是 BSD 许可。用来检查更新。
* [Yams](https://github.com/jpsim/Yams) 5.4.0，MIT。用来读写 YAML。
* [SwiftSoup](https://github.com/PlayCover/SwiftSoup) 提交 `6d808c05`，MIT。官方仓库的分支，没有版本号。用来解析网页。

游戏工具编译时还会用到这些，它们不在游匣的 `Package.resolved` 里：

* [SwordRPC](https://github.com/PlayCover/SwordRPC)，MIT。游戏工具工程跟踪它的 `main` 分支，本仓库没有锁死提交号。用来做 Discord 状态。
* [swift-nio](https://github.com/apple/swift-nio) 的 `NIOCore` 和 `NIOPosix`，Apache-2.0。SwordRPC 用它们做套接字。版本在编译游戏工具时解析，这里没有锁文件。

游戏工具源码里直接拷进来的片段：

* [CircleMenu](https://github.com/ramotion/circle-menu)（Ramotion）。`PlayTools/PlayTools/Editor/Views/CircleMenu/` 三个 Swift 文件自带 MIT 许可全文。
* PTFakeTouch（PugaTang，2016）。在 `PlayTools/PlayTools/Controls/PTFakeTouch/`。文件头只有版权声明，本仓库没有单独的许可文本。以前文档指向的 `Ret70/PTFakeTouch` 仓库已经不存在。
* KIF 的触摸辅助（Square）。`UITouch-KIFAdditions.h` 和 `.m` 的文件头指向 Square 的 LICENSE。上游 [square/KIF](https://github.com/square/KIF) 是 Apache-2.0。本仓库只拷了这两个文件，没有把那份 LICENSE 放进来。
* 私有 UIKit 声明（Watanabe Toshinori，2019）。`UITouch+Private.h`、`UIEvent+Private.h`、`UIApplication+Private.h` 只有版权声明，文件里没有授权条款。

感谢 @iVoider 做出这个项目。

**English**

The list below follows the packages the app target actually links, and the source already copied into this repository. Swift package versions come from `PlayCover.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`.

Linked directly by the PlayCover app target:

* [Injection](https://github.com/paradiseduo/inject) 1.2.1, GPL-3.0. It writes load commands into executables. The `inject` command-line tool in the same repository also depends on [swift-argument-parser](https://github.com/apple/swift-argument-parser) 1.8.2 (Apache-2.0). The app links the `Injection` library and does not include that command-line tool. `Package.resolved` still records argument-parser.
* [DownloadManager](https://github.com/shapedbyiris/download-manager) 0.1.0, MIT. It downloads packages.
* [DataCache](https://github.com/huynguyencong/DataCache) 1.7.0, MIT. It stores a local cache.
* [CachedAsyncImage](https://github.com/bullinnyc/CachedAsyncImage) 2.6.0, MIT. It shows cached remote images.
* [Sparkle](https://github.com/sparkle-project/Sparkle) 2.10.1. The main license is MIT. The bsdiff portion in the same `LICENSE` is BSD. It checks for updates.
* [Yams](https://github.com/jpsim/Yams) 5.4.0, MIT. It reads and writes YAML.
* [SwiftSoup](https://github.com/PlayCover/SwiftSoup) commit `6d808c05`, MIT. This is a fork, and it has no version tag. It parses HTML.

PlayTools also uses the following when it is built. They are not in PlayCover’s `Package.resolved`:

* [SwordRPC](https://github.com/PlayCover/SwordRPC), MIT. The PlayTools project tracks its `main` branch. This repository does not pin a commit. It publishes Discord presence.
* `NIOCore` and `NIOPosix` from [swift-nio](https://github.com/apple/swift-nio), Apache-2.0. SwordRPC uses them for sockets. The version is resolved when PlayTools is built. There is no lockfile here.

Pieces copied into the PlayTools source tree:

* [CircleMenu](https://github.com/ramotion/circle-menu) (Ramotion). The three Swift files under `PlayTools/PlayTools/Editor/Views/CircleMenu/` include the full MIT license.
* PTFakeTouch (PugaTang, 2016), under `PlayTools/PlayTools/Controls/PTFakeTouch/`. The file headers are copyright notices only. This repository has no separate license text for them. The `Ret70/PTFakeTouch` repository previously linked from the docs no longer exists.
* KIF touch helpers (Square). The headers of `UITouch-KIFAdditions.h` and `.m` point at Square’s LICENSE. Upstream [square/KIF](https://github.com/square/KIF) is Apache-2.0. This repository copied those two files and did not include that LICENSE.
* Private UIKit declarations (Watanabe Toshinori, 2019). `UITouch+Private.h`, `UIEvent+Private.h`, and `UIApplication+Private.h` contain a copyright notice and no permission grant.

Thanks to @iVoider for creating this project.


<p align="right"><a href="#top">⬆️ Back to top️</a></p>



<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/PlayCover/PlayCover.svg?style=for-the-badge
[contributors-url]: https://github.com/PlayCover/PlayCover/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/PlayCover/PlayCover.svg?style=for-the-badge
[forks-url]: https://github.com/PlayCover/PlayCover/network/members
[stars-shield]: https://img.shields.io/github/stars/PlayCover/PlayCover.svg?style=for-the-badge
[stars-url]: https://github.com/PlayCover/PlayCover/stargazers
[issues-shield]: https://img.shields.io/github/issues/PlayCover/PlayCover.svg?style=for-the-badge
[issues-url]: https://github.com/PlayCover/PlayCover/issues
[license-shield]: https://img.shields.io/github/license/PlayCover/PlayCover.svg?style=for-the-badge
[license-url]: https://github.com/PlayCover/PlayCover/blob/master/LICENSE
