## Purpose

今天已经能安装的 64 位包保持原来的转换结果。只有 32 位的包不走这条转换，导入和启动都直接拒绝。

## ADDED Requirements

### Requirement: Existing 64-bit installs keep the current conversion

已经能安装的 64 位 IPA，安装后的版本命令转换结果MUST 与改动前一致。

#### Scenario: Known 64-bit package

- **WHEN** 用户安装一个改动前可以安装的 64 位 IPA
- **THEN** 版本命令的转换结果与改动前相同，并且安装可以完成

### Requirement: 32-bit packages do not use the 64-bit converter

只有 32 位、没有 arm64 的 IPA，MUST NOT 进入 64 位转换。

#### Scenario: Armv7-only package is not converted as arm64

- **WHEN** 用户导入一个没有 arm64 的 32 位 IPA
- **THEN** 64 位转换没有被执行

### Requirement: 32-bit packages are refused

只有 32 位、没有 arm64 的 IPA，MUST NOT 被安装或启动。产品不下载、不内置、不启动 32 位运行器。

#### Scenario: Armv7-only package is refused

- **WHEN** 用户导入或启动一个没有 arm64 的 32 位 IPA
- **THEN** 安装或启动失败，并给出 32 位包不受支持的说明。64 位转换没有被执行

### Requirement: 64-bit installs do not depend on a 32-bit runner

产品不再提供 32 位运行器。64 位安装 MUST 仍然可以完成。

#### Scenario: 64-bit install without a 32-bit runner

- **WHEN** 用户安装一个 64 位 IPA
- **THEN** 该 64 位 IPA 仍按冻结的转换路径安装完成
