## Purpose

应用详细信息里显示的替身路径必须和访达里的真实替身一致；导出给 Sideloadly 时，对方没安装也要让人看见说明。

## ADDED Requirements

### Requirement: Alias path matches the real shortcut

应用详细信息里的替身路径MUST 是真实替身：用户应用目录下的 PlayCover 文件夹、应用显示名、以及 `.app`。

#### Scenario: Info shows the shortcut

- **WHEN** 用户打开某个已安装应用的详细信息
- **THEN** 显示的替身路径以该应用的显示名和 `.app` 结尾，并且该路径上的替身指向这个应用

### Requirement: Sideloadly export still finishes when Sideloadly is missing

为 Sideloadly 导出时，若本机没有 Sideloadly，导出文件仍MUST 生成并在访达中显示，同时必须有一条给人看的说明，不能只有后台日志。

#### Scenario: Sideloadly is not installed

- **WHEN** 用户把一个 IPA 导出给 Sideloadly，且本机找不到 Sideloadly
- **THEN** 导出文件已生成并在访达中显示，并且用户能看到找不到 Sideloadly 的说明
