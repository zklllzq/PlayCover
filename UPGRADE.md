# Upgrade notes

## 4.0.0 (40001)

- New apps start with Discord activity off. Apps that already saved the switch as on stay on. The link is rebuilt each time that app launches.
- Settings are grouped into Common, Compatibility, and Account, both for each app and for PlayCover itself. IPA sources stay in Common.
- Source links can add, remove, and refresh a source. Remove and refresh no longer open the add-source sheet.
- App details show the real shortcut path, ending in the app name and `.app`.
- Exporting for Sideloadly still writes the file if Sideloadly is not installed, and shows a message.
- 32-bit packages are refused. PlayCover does not download or start a 32-bit runner. 64-bit packages keep the existing conversion.
