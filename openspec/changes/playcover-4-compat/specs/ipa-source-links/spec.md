## Purpose

用已经注册的链接完成来源的添加、删除和重新拉取，避免删除或更新只是打开添加表单。

## ADDED Requirements

### Requirement: Add source from link

用已注册的链接加上 `source`、`action=add` 和 `url` 时，MUST 把该地址加入来源列表。

#### Scenario: Add a new address

- **WHEN** 用户打开带有添加动作和来源地址的已注册链接
- **THEN** 该地址出现在来源列表中

### Requirement: Remove source from link

用同一链接形式加上 `action=remove` 时，MUST 按地址删除来源，且不再显示该来源。

#### Scenario: Remove a known address

- **WHEN** 用户打开带有删除动作的链接，且地址已在来源列表中
- **THEN** 该来源从列表中消失

#### Scenario: Remove an unknown address

- **WHEN** 用户打开带有删除动作的链接，且地址不在来源列表中
- **THEN** 用户看到说明，并且添加来源的表单没有打开

### Requirement: Refresh source without changing its address

用同一链接形式加上 `action=update` 时，MUST 按地址重新拉取该来源的目录，已保存的地址保持不变。

#### Scenario: Refresh a known address

- **WHEN** 用户打开带有更新动作的链接，且地址已在来源列表中
- **THEN** 该来源的目录被重新拉取，列表里保存的地址与打开链接前相同

#### Scenario: Refresh an unknown address

- **WHEN** 用户打开带有更新动作的链接，且地址不在来源列表中
- **THEN** 用户看到说明，并且添加来源的表单没有打开
