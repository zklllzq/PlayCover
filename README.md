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

<!-- GETTING STARTED -->
## 开始使用 | Getting Started

**简体中文**

按下面的步骤即可开始运行《原神》和许多其他游戏。

### 环境

目前游匣只能在 Apple 芯片的 Mac 上运行，也就是 M 系列芯片（例如 M1）。Intel Mac 可以考虑 Boot Camp 或模拟器。

### 下载

稳定版可以在[这里](https://github.com/PlayCover/PlayCover/releases)下载，也可以按文档从源码构建。

### 文档

安装和使用说明见[文档](https://playcover.github.io/PlayBook)。

### Homebrew

我们提供 [Homebrew](https://brew.sh) 的 [游匣 cask](https://github.com/PlayCover/homebrew-playcover/blob/master/Casks/playcover-community.rb)。安装命令如下。

**English**

Follow the instructions below to get Genshin Impact, and many other games, up and running in no time.

### Prerequisites

At the moment, PlayCover can only run on Apple Silicon Macs. This means that only devices with M-series SoCs (eg. M1) are supported.

If you have an Intel Mac, you can explore alternatives like Bootcamp or emulators.

### Download

You can download stable releases [here](https://github.com/PlayCover/PlayCover/releases), or build from source by following the instructions in the Documentation.

### Documentation

To learn how to setup and use PlayCover, visit the documentation [here](https://playcover.github.io/PlayBook).

### Homebrew Cask

We host a [Homebrew](https://brew.sh) tap with the [PlayCover cask](https://github.com/PlayCover/homebrew-playcover/blob/master/Casks/playcover-community.rb). To install from it run:

```sh
brew install --cask PlayCover/playcover/playcover-community
```

**简体中文 · 卸载**

1. 运行 `brew uninstall --cask playcover-community` 移除游匣；
2. 运行 `brew untap PlayCover/playcover` 去掉 tap。

**English · Uninstall**

1. Remove PlayCover using `brew uninstall --cask playcover-community`;
2. Untap `PlayCover/playcover` with `brew untap PlayCover/playcover`.

<p align="right"><a href="#top">⬆️ Back to top️</a></p>



<!-- LICENSE -->
## 许可 | License

**简体中文**

以 GPLv3 许可发布。详见 `LICENSE`。

**English**

Distributed under the GPLv3 License. See `LICENSE` for more information.



<!-- CONTACT -->
## 联系 | Contact

Lucas Lee - playcover@lucas.icu

Depal - depal@playcover.io




<!-- ACKNOWLEDGMENTS -->
## 使用的库 | Libraries Used

**简体中文**

本项目使用了下面这些开源库。

**English**

These open source libraries were used to create this project.

* [inject](https://github.com/paradiseduo/inject)
* [PTFakeTouch](https://github.com/Ret70/PTFakeTouch)
* [DownloadManager](https://github.com/shapedbyiris/download-manager)
* [DataCache](https://github.com/huynguyencong/DataCache)
* [SwiftUI CachedAsyncImage](https://github.com/bullinnyc/CachedAsyncImage)

* 感谢 @iVoider 做出这个项目。Thanks to @iVoider for creating such a great project!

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
