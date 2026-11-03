## Purpose

每个应用的设置和全局设置都按常用、兼容、账号三层摆放，使用的人不用在两套分页里找同一个开关。

## ADDED Requirements

### Requirement: Settings use three layers

每个应用的设置和全局设置都MUST 分成且只分成三层：常用、兼容、账号。

#### Scenario: Open per-app settings

- **WHEN** 用户打开某个已安装应用的设置
- **THEN** 只能看到常用、兼容、账号这三层

#### Scenario: Open app-wide settings

- **WHEN** 用户打开 PlayCover 自己的设置
- **THEN** 只能看到常用、兼容、账号这三层

### Requirement: Common layer contents

常用层MUST 包含键位、画面与全屏、只读的应用信息、检查更新，以及安装时的默认选项。

#### Scenario: Common controls stay available

- **WHEN** 用户打开常用层
- **THEN** 键位开关、画面与全屏、检查更新和安装默认选项都在这一层，并且仍可修改

### Requirement: Compatibility layer contents

兼容层MUST 包含绕过与调试、插件、Metal 性能面板，以及系统框架相关开关。

#### Scenario: Compatibility controls stay available

- **WHEN** 用户打开兼容层
- **THEN** 绕过、调试、插件和 Metal 性能面板都在这一层，并且仍可修改

### Requirement: Account layer contents

账号层MUST 包含 PlayChain、KeyCover、Discord 动态，以及卸载时要清除哪些数据。

#### Scenario: Account controls stay available

- **WHEN** 用户打开账号层
- **THEN** PlayChain、KeyCover、Discord 动态和卸载清理选项都在这一层，并且仍可修改
