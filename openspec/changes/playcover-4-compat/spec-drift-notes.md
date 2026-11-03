# Spec Drift Notes

每行格式：`- [ADDED|MODIFIED|REMOVED|RENAMED] capability/<name> · 一句话变更 | source: Phase5|Phase6 task/QA | ref: <文件或模块>`

- [MODIFIED] capability/settings-layers · 全局「兼容」层没有重复每个应用的绕过开关，只说明它们在应用自己的兼容层里；来源管理留在全局常用层 | source: Phase5 task/2.1 | ref: PlayCoverSettingsView.swift
- [MODIFIED] capability/ios-ipa-compat · 32 位包会拒绝进入 64 位转换并提示能力库尚未接入，还不能正常运行。任务 5.2 未完成 | source: Phase5 task/5.2 | ref: Installer.swift

