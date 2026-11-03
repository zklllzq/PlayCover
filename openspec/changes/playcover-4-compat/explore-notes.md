---
type: Explore Notes
title: Explore — playcover-4-compat
description: Phase 1 探索结论（req-to-deliver）。
tags: [req-to-deliver, explore, phase-1]
timestamp: 2026-11-01T22:40:00+08:00
change: playcover-4-compat
---

# 探索笔记 — 升到 4.0，并补兼容与设置

`investigator: skipped` — 环境里没有 cavecrew 这种探查助手；图查询给出 109 个节点、没有收成三处入口。改哪些目录已经能从查询和直接读文件确定，所以没有再全库乱扫。

`graphify_bootstrap: ok` — `graphify update .` 退出码 0。图为 1226 节点、2389 边、61 个社区。查询「Discord / 设置 / 安装 / PlayTools / 版本」从 `PlayTools` 与 `UpdateScheme.Version` 扩出安装、签名、插件、键位、钥匙串，没有收成 ≤3 个模块。本需求本来就跨多处。

## 历史记忆核对

无 `openspec/project-memory.md`，无索引，无知识库。

| 条目 | 结果 |
|---|---|
| 边界与禁区 | 不适用（没有记忆文件） |
| 架构锚点 | 不适用 |
| 流程偏好 | 不适用 |

## 图里和这次有关的落点

```text
导入 IPA → Installer.runPipeline
            ├─ Macho.convertMacho（只留 arm64，版本命令改成 Mac Catalyst）
            ├─ AppInfo.assert(minimumVersion: 11)
            └─ PlayTools.installInIPA（注入已编译的 PlayTools）
启动 → PlayApp.init（此刻做一次 Discord 链接）
     → AppLauncher.launch → 重签 → NSWorkspace 打开
每个应用的设置页 → AppSettingsView 五个标签
全局设置 → PlayCoverSettingsView 五个标签
```

## 七条需求对照现状

### 1. Discord 默认关，并在启动时按开关重建链接

- 默认是开。`DiscordActivity.enable` 初始值是 `true`（`PlayCover/Model/DiscordActivity.swift`）。新建应用、或设置里没有这段时，会按开处理。
- 链接只在载入应用时做一次。`PlayApp.init` 调用 `loadDiscordIPC()`（`PlayCover/Utils/Extensions/PlayAppExtensions.swift`）。那个函数先清掉容器 `tmp` 里旧的 `discord-ipc-*`，开关关着就返回；开着才把用户临时目录里的 Discord 套接字链进来。
- 启动路径 `AppLauncher.launch` 不再做这件事。所以：库加载之后才打开 Discord、或中途改了开关，正在用的这次启动对不上。
- 开关开着时，签名授权还会加上网络与进程通信例外（`Entitlements.swift`）。

可做：新建默认改为关；已保存的「开」不要偷偷改掉。每次真正启动前按当前开关重做链接。

### 2. 设置页收成三层

现在有两套设置，都不是三层：

- 每个应用：键位、画面、绕过、杂项、详细信息（`AppSettingsView.swift`）。绕过和杂项里堆了 PlayChain、越狱绕过、插件、调试器、Metal 面板。
- 全局：更新、IPA 来源、KeyCover、安装、卸载（`PlayCoverSettingsView.swift`）。

「三层」这句话没有写明哪三层。先前对话里的理解是：常用（键位、分辨率、机型、全屏）、兼容（绕过、Unity、调试、插件）、账号（PlayChain、KeyCover）。这只是理解，还没经你确认。

### 3. 游戏特例脱离二进制

仓库里没有 PlayTools 的源码。`ThirdParty/PlayTools/` 是编好的 xcframework。终末地弹窗拦截（`PlayShadow`，包名 `com.gryphline.endfield.ios` / `com.hypergryph.endfield`）只在这个二进制的字符串里，Swift 源码搜不到。

没有源码就改不了那段注入逻辑，也编不出新的 PlayTools。能外置的只有 PlayCover 自己的规则（例如禁止名单在 `PlayApp.swift`）。这次若坚持「从二进制里拆出来」，会被卡在缺源码。

### 4. 补完：Sideloadly、链接动作、替身路径

- **Sideloadly 导出**主路径已有（`MenuBarView.swift`）：安装进行中会拒绝；成功后在访达里显示，并尝试用 Sideloadly 打开。找不到 Sideloadly 时只写一条日志「Could not find Sideloadly!」，没有给人看的说明。补完指这一处提示，不是重做导出。
- **链接**：`Info.plist` 注册的是 `apple-magnifier`，不是注释里的 `playcoverapp`。`URLHandler` 只处理 host `source`。`add` / `remove` / `update` 都只是把地址填进「添加来源」表单（`IPASourceSettings.swift` 的 `onAppear`），删除和更新并不会执行。`URLTypes` 里的 keymap、app 没有处理。
- **替身路径显示错误**：真正的替身是 `~/Applications/PlayCover/<应用名>.app`（`PlayApp.createAlias`）。详细信息页写成了目录加 Bundle ID，没有 `.app`（`InfoSettingsView.swift` 约第 64 行）。

### 5. 版本 4.0.0（40001）

`PlayCover.xcodeproj/project.pbxproj` 里三处配置现在是 `MARKETING_VERSION = 3.1.0`、`CURRENT_PROJECT_VERSION = 1633`。`Info.plist` 用这两个变量，不要手改 plist。调用消息已明示，允许改。

### 6. 继续优化架构

已有分法：`AppEnvironment` 组装长生命周期对象；启动在 `AppLauncher`；重签在 `AppSigner`；钥匙串加密在 `KeyCoverService`。`PlayTools.swift` 仍偏大（安装、插件、授权读取都在里面）。

「继续优化」没有边界。若理解成大重写，会和兼容、设置抢同一轮，容易把现有能玩的路径改坏。

### 7. iOS 6～iOS 27 的包，且不弄坏现有兼容

现状：

- 只保留 arm64。胖二进制里没有 arm64 就失败（`Macho.stripBinary`）。iOS 6 到大约 iOS 10 的包很多是 32 位，Apple 芯片 Mac 不能跑。
- `replaceVersionCommand` 把最后一个 iPhone/Mac 版本命令换成固定的 Mac Catalyst：最低 11.0、SDK 14.0、工具数为 0、命令长度 24 字节。新系统做的包如果版本命令更长，这里有重叠或截断的风险。
- `assert(minimumVersion:)` 的实际行为是：清单里的最低系统 **大于 11** 时，把它改写成 `"11"`；小于等于 11 的原样留下。它不会把 iOS 6 抬到 11。

因此「iOS 6 到 27 都能导入并运行」做不到字面意义。能做的是：64 位包继续按现在的转换走；不把已经能玩的版本命令逻辑改成更严；32 位明确失败并说明原因；更新的 SDK 只在不破坏现有包的前提下，把版本命令换得更稳。

## 工作区里已有、但不在这七条里

`PlayCover/Services/AppLauncher.swift` 有未提交改动：息屏开关关掉时，前台不再抓睡眠断言。本次范围不扩大去改它的产品含义，除非后面单独立项。分支 `req/playcover-4-compat` 上带着这份未提交diff。

## 需求分析报告：升到 4.0，并补兼容与设置

### 1. 问题定义

- 核心问题：默认行为和文案不一致（Discord 默认开、息屏先前不看开关已另改）、设置难找、几处半成品（链接删除/更新、替身路径）、以及「很旧到很新的安装包都能跑」超出了当前转换器的能力。
- 来源：维护者本轮列出的七条。
- 紧迫性：版本号要升到 4.0.0（40001），适合把能落地的行为收成这一版，而不是把跑不了的范围写进版本承诺。

### 2. 利益相关方

| 谁 | 在意什么 |
|---|---|
| 维护者（你） | 这七条都有着落，现有游戏别坏 |
| 在 Mac 上玩 iOS 游戏的人 | 安装、键位、登录还和现在一样能用 |
| 用 Discord 的人 | 不想装完就在资料页显示「正在玩」 |
| 以后改游戏特例的人 | 不要继续把特例焊进没有源码的二进制 |

### 3. 约束

- 必须在功能分支 `req/playcover-4-compat` 上做，不能在 `main` 上做。
- 版本号按明示改为 4.0.0 / 40001。
- 没有 PlayTools 源码，注入进去的游戏内逻辑改不到。
- Apple 芯片只跑 arm64。32 位 iOS 6 包不能靠改 Swift 变成能运行。
- 已有能玩的 iOS 版本路径不能被这次改坏。

### 4. 风险

| 风险 | 可能性 | 影响 | 应对 |
|---|---|---|---|
| 为了「支持到 iOS 27」改版本命令，把现在能开的游戏改坏 | 高，如果大改 `replaceVersionCommand` | 高 | 旧包走现有路径；新命令只加分支，不替换旧行为 |
| 把 32 位失败说成「已支持 iOS 6」 | 中 | 高 | 文档和界面写明只支持带 arm64 的包 |
| 设置三层分错，常用开关被藏起来 | 中 | 中 | 先确认三层分别放什么 |
| 改链接名字导致旧的 `apple-magnifier` 书签失效 | 中，如果改 scheme | 中 | 默认沿用已注册的名字，只补上删除和更新 |
| 架构大重写拖住版本 | 高，如果范围不收 | 高 | 只整理这次碰到的启动和设置边界 |

### 5. 建议方向

1. **这一版只做能看见、能说清的修正（建议）。** Discord 默认关并在启动时重做链接；设置按确认后的三层收；链接的删除/更新做完；替身路径显示改对；Sideloadly 找不到时给出说明；版本号改掉。兼容只保证现有 arm64 路径不回退，32 位明确不支持。
2. **兼容单独立项。** 专门处理更新的 Mach-O 版本命令，并用一批已知能玩的包做对照。这一版只加失败说明，不动转换公式。
3. **游戏特例和架构大整理往后放。** 等有 PlayTools 源码再拆二进制；架构只做这次文件边界内的整理。

### 6. 待确认问题

1. 设置三层是否就是：常用、兼容、账号。
2. iOS 范围是否接受：只承诺 arm64；32 位安装失败并说明；不把现有转换改严。
3. 没有 PlayTools 源码时，游戏特例这一条是否改成「这次不动二进制」。
4. 架构优化是否只做和上面几条有关的整理。
5. 外部链接是否继续用已经注册的 `apple-magnifier`，并把删除来源、更新来源做完。

## 拟写入的方案文件

本关不写方案文件。上面路径留在探索笔记里，等下一关再决定要不要写进方案。
