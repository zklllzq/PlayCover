//
//  GraphicsSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

extension AppSettingsCommonPage {
    var graphicsDevice: some View {
        Picker("settings.picker.iosDevice", selection: $settings.settings.iosDeviceModel) {
            Text("settings.device.iPad6,7").tag("iPad6,7")
            Text("settings.device.iPad8,6").tag("iPad8,6")
            Text("settings.device.iPad13,8").tag("iPad13,8")
            Text("settings.device.iPad14,5").tag("iPad14,5")
            Text("settings.device.iPad16,6").tag("iPad16,6")
            Text("settings.device.iPad17,4").tag("iPad17,4")
            Divider()
            Text("settings.device.iPhone14,3").tag("iPhone14,3")
            Text("settings.device.iPhone15,3").tag("iPhone15,3")
            Text("settings.device.iPhone16,2").tag("iPhone16,2")
            Text("settings.device.iPhone17,2").tag("iPhone17,2")
        }
        .pickerStyle(.menu)
    }

    var graphicsResolution: some View {
        SettingsControlRow {
            VStack(alignment: .leading, spacing: 2) {
                Text("settings.picker.adaptiveRes")
                if settings.settings.resolution == 1 {
                    let detected = AppSettings.autoResolution()
                    Text("\(NSLocalizedString("settings.text.detectedResolution", comment: "")) \(detected.width) x \(detected.height)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                if showResolutionWarning {
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.triangle")
                        Text("settings.highResolution")
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                }
            }
        } control: {
            Picker("", selection: $settings.settings.resolution) {
                Text("settings.picker.adaptiveRes.0").tag(0)
                Text("settings.picker.adaptiveRes.1").tag(1)
                Text("1080p").tag(2)
                Text("1440p").tag(3)
                Text("4K").tag(4)
                Text("settings.picker.adaptiveRes.5").tag(5)
                Text("settings.picker.adaptiveRes.6").tag(6)
                if usesPlayTools || settings.settings.resolution == 7 {
                    Text("settings.picker.adaptiveRes.7").tag(7)
                }
            }
            .labelsHidden()
            .pickerStyle(.menu)
        }
        .help("settings.picker.adaptiveRes.help")
    }

    var graphicsCustomWidth: some View {
        dimensionRow("settings.text.customWidth", value: $customWidth)
    }

    var graphicsCustomHeight: some View {
        dimensionRow("settings.text.customHeight", value: $customHeight)
    }

    var graphicsAspectRatio: some View {
        Picker("settings.picker.aspectRatio", selection: $settings.settings.aspectRatio) {
            Text("4:3").tag(0)
            Text("16:9").tag(1)
            Text("16:10").tag(2)
        }
        .pickerStyle(.menu)
    }

    var graphicsResizableAspect: some View {
        Picker("settings.picker.aspectRatio", selection: $settings.settings.resizableAspectRatioType) {
            Text("settings.picker.aspectRatio.free").tag(0)
            Text("settings.picker.aspectRatio.custom").tag(1)
            Text("4:3").tag(2)
            Text("16:9").tag(3)
            Text("16:10").tag(4)
        }
        .pickerStyle(.menu)
    }

    var graphicsCustomAspect: some View {
        LabeledContent("settings.picker.aspectRatio.custom") {
            HStack(spacing: 6) {
                dimensionField($settings.settings.resizableAspectRatioWidth)
                Text(":")
                dimensionField($settings.settings.resizableAspectRatioHeight)
            }
        }
    }

    var graphicsScaler: some View {
        LabeledContent {
            Slider(value: $customScaler, in: 0.5...4.0)
        } label: {
            Text(String(format: NSLocalizedString("settings.slider.resolutionScaler", comment: ""),
                        customScaler))
        }
    }

    var graphicsWindowFix: some View {
        Toggle("settings.picker.windowFix", isOn: $settings.settings.inverseScreenValues)
            .help("settings.picker.windowFix.help")
            .onChange(of: settings.settings.inverseScreenValues) {
                settings.settings.windowFixMethod = 0
            }
    }

    var graphicsWindowFixMethod: some View {
        SettingsControlRow {
            VStack(alignment: .leading, spacing: 2) {
                Text("settings.picker.windowFixMethod")
                if settings.settings.resolution != 0 {
                    Text("settings.picker.windowFixMethod.unavailable")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        } control: {
            Picker("", selection: $settings.settings.windowFixMethod) {
                Text("settings.picker.windowFixMethod.0").tag(0)
                Text("settings.picker.windowFixMethod.1").tag(1)
            }
            .labelsHidden()
            .pickerStyle(.menu)
            .disabled(settings.settings.resolution != 0)
        }
        .help("settings.picker.windowFixMethod.help")
    }

    var graphicsSmartAdaptShift: some View {
        CaptionedToggle(title: "settings.toggle.sdkShift",
                        isOn: $settings.settings.sdkShift,
                        help: "settings.toggle.sdkShift.help")
    }

    var graphicsCamera: some View {
        Group {
            Picker("settings.picker.cameraRotation", selection: $settings.settings.cameraRotation) {
                Text("settings.picker.cameraRotation.auto").tag(-1)
                Text("settings.picker.cameraRotation.app").tag(-2)
                Text("0°").tag(0)
                Text("90°").tag(90)
                Text("180°").tag(180)
                Text("270°").tag(270)
            }
            .pickerStyle(.menu)
            Picker("settings.picker.cameraFrontMirror", selection: $settings.settings.cameraFrontMirror) {
                Text("settings.picker.cameraMirror.auto").tag(-1)
                Text("settings.picker.cameraMirror.on").tag(1)
                Text("settings.picker.cameraMirror.off").tag(0)
            }
            .pickerStyle(.menu)
            Picker("settings.picker.cameraBackMirror", selection: $settings.settings.cameraBackMirror) {
                Text("settings.picker.cameraMirror.auto").tag(-1)
                Text("settings.picker.cameraMirror.on").tag(1)
                Text("settings.picker.cameraMirror.off").tag(0)
            }
            .pickerStyle(.menu)
        }
    }

    var graphicsOverrideFullScreen: some View {
        CaptionedToggle(title: "settings.toggle.overrideFullScreen",
                        isOn: $settings.settings.overrideFullScreen,
                        caption: settings.settings.playToolsOwnsWindow
                            ? "settings.subtitle.resizableBlocksFullScreen" : nil,
                        help: "settings.toggle.overrideFullScreen.help")
    }

    var graphicsRotation: some View {
        Picker("settings.settings.displayRotation", selection: $settings.settings.displayRotation) {
            Text("settings.settings.displayRotation.default").tag(0)
            Text("settings.settings.displayRotation.portrait").tag(1)
            Text("settings.settings.displayRotation.landscapeRight").tag(2)
            Text("settings.settings.displayRotation.portraitUpsideDown").tag(3)
            Text("settings.settings.displayRotation.flipFix").tag(4)
        }
        .pickerStyle(.menu)
    }

    var graphicsDisableSleep: some View {
        Toggle("settings.toggle.disableDisplaySleep", isOn: $settings.settings.disableTimeout)
            .help("settings.toggle.disableDisplaySleep.help")
    }

    var graphicsHideTitleBar: some View {
        Toggle("settings.toggle.hideTitleBar", isOn: $settings.settings.hideTitleBar)
    }

    var graphicsFloating: some View {
        Toggle("settings.toggle.floatingWindow", isOn: $settings.settings.floatingWindow)
    }

    func setResolution() {
        var width: Int
        var height: Int

        switch settings.settings.resolution {
        case 1:
            let resolution = AppSettings.autoResolution()
            width = resolution.width
            height = resolution.height
        case 2:
            height = 1080
            width = getWidthFromAspectRatio(height)
        case 3:
            height = 1440
            width = getWidthFromAspectRatio(height)
        case 4:
            height = 2160
            width = getWidthFromAspectRatio(height)
        case 5:
            width = customWidth
            height = customHeight
        case 7:
            settings.settings.customScaler = customScaler
            showResolutionWarning = false
            return
        default:
            height = 1080
            width = 1920
        }

        settings.settings.windowWidth = width
        settings.settings.windowHeight = height
        settings.settings.customScaler = customScaler

        showResolutionWarning = Double(width * height) * customScaler >= 2_621_440 * 2.0
    }

    func setAspectRatioForResizableWindow() {
        var widthRatio = 0
        var heightRatio = 0

        switch settings.settings.resizableAspectRatioType {
        case 0:
            widthRatio = 0
            heightRatio = 0
        case 1:
            widthRatio = settings.settings.resizableAspectRatioWidth
            heightRatio = settings.settings.resizableAspectRatioHeight
        case 2:
            widthRatio = 4
            heightRatio = 3
        case 3:
            widthRatio = 16
            heightRatio = 9
        case 4:
            widthRatio = 16
            heightRatio = 10
        default:
            widthRatio = 16
            heightRatio = 9
        }

        settings.settings.resizableAspectRatioWidth = widthRatio
        settings.settings.resizableAspectRatioHeight = heightRatio
    }

    private func dimensionRow(_ title: LocalizedStringKey, value: Binding<Int>) -> some View {
        LabeledContent(title) {
            HStack(spacing: 8) {
                dimensionField(value)
                Stepper("", onIncrement: {
                    value.wrappedValue += 1
                }, onDecrement: {
                    value.wrappedValue -= 1
                })
                .labelsHidden()
            }
        }
    }

    private func dimensionField(_ value: Binding<Int>) -> some View {
        TextField("", value: value, formatter: AppSettingsCommonPage.number)
            .frame(width: 72)
            .multilineTextAlignment(.trailing)
            .onSubmit { NSApp.keyWindow?.makeFirstResponder(nil) }
    }

    private func getWidthFromAspectRatio(_ height: Int) -> Int {
        var widthRatio: Int
        var heightRatio: Int

        switch settings.settings.aspectRatio {
        case 0:
            widthRatio = 4
            heightRatio = 3
        case 1:
            widthRatio = 16
            heightRatio = 9
        case 2:
            widthRatio = 16
            heightRatio = 10
        default:
            widthRatio = 16
            heightRatio = 9
        }
        return (height / heightRatio) * widthRatio
    }
}
