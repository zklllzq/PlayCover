## Purpose

新导入的应用默认不向 Discord 显示「正在玩」，已经打开过的保持原样，并且每次启动都按当前开关重建链接。

## ADDED Requirements

### Requirement: New apps start with Discord activity off

新导入且还没有 Discord 设置的应用，Discord 动态开关MUST 是关。

#### Scenario: First import

- **WHEN** 用户导入一个从未保存过 Discord 设置的应用
- **THEN** 该应用的 Discord 动态开关为关

### Requirement: Saved Discord choice is kept

已经写在设置里的 Discord 开关，升级后MUST 保持原值。

#### Scenario: Previously enabled

- **WHEN** 该应用的设置里 Discord 动态已经是开
- **THEN** 升级后开关仍是开

#### Scenario: Previously disabled

- **WHEN** 该应用的设置里 Discord 动态已经是关
- **THEN** 升级后开关仍是关

### Requirement: Launch follows the current switch

每次启动应用时，MUST 按启动当时的开关建立或撤掉 Discord 链接。应用库载入之后才改的开关，下一次启动必须生效。

#### Scenario: Switch on at launch

- **WHEN** 用户启动应用且此时 Discord 动态为开
- **THEN** 这次启动带有可用的 Discord 链接

#### Scenario: Switch off at launch

- **WHEN** 用户启动应用且此时 Discord 动态为关
- **THEN** 这次启动没有 Discord 链接

#### Scenario: Switch changed after the library loaded

- **WHEN** 应用库已经载入后用户改了开关，然后再次启动该应用
- **THEN** 这次启动使用的是改完之后的开关，而不是载入应用库时的开关
