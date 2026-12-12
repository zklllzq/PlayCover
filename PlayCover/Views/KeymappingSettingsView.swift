//
//  KeymappingSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

extension AppSettingsCommonPage {
    var keymapEnabled: some View {
        Toggle("settings.toggle.km", isOn: $settings.settings.keymapping)
            .help("settings.toggle.km.help")
    }

    var keymapAuto: some View {
        Toggle("settings.toggle.autoKM", isOn: $settings.settings.noKMOnInput)
            .help("settings.toggle.autoKM.help")
    }

    var keymapScroll: some View {
        Toggle("settings.toggle.enableScrollWheel", isOn: $settings.settings.enableScrollWheel)
            .help("settings.toggle.enableScrollWheel.help")
    }

    var keymapBuiltinMouse: some View {
        Toggle("settings.toggle.disableBuiltinMouse", isOn: $settings.settings.disableBuiltinMouse)
            .help("settings.toggle.disableBuiltinMouse.help")
    }

    var keymapSensitivity: some View {
        LabeledContent {
            Slider(value: $settings.settings.sensitivity, in: 0...100)
                .disabled(!settings.settings.keymapping)
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                Text(String(format: NSLocalizedString("settings.slider.mouseSensitivity", comment: ""),
                            Double(settings.settings.sensitivity)))
                if !settings.settings.keymapping {
                    Text("settings.subtitle.needsKeymapping")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    var keymapScrollSpeed: some View {
        LabeledContent {
            Slider(value: $settings.settings.scrollWheelSpeed, in: 0.25...10)
                .disabled(!settings.settings.keymapping || !settings.settings.enableScrollWheel)
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                Text(String(format: NSLocalizedString("settings.slider.scrollWheelSpeed", comment: ""),
                            Double(settings.settings.scrollWheelSpeed)))
                if !settings.settings.keymapping || !settings.settings.enableScrollWheel {
                    Text("settings.subtitle.needsScrollWheel")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .help("settings.slider.scrollWheelSpeed.help")
    }
}
