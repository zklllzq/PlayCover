//
//  AppSettingsView.swift
//  PlayCover
//
//  Created by Isaac Marovitz on 14/08/2022.
//

import SwiftUI

enum BlockingTask {
    case none, playTools, introspection, iosFrameworks, applicationCategoryType
}

struct AppSettingsView: View {
    @Environment(ToastVM.self) private var toasts
    @Environment(AppsVM.self) private var apps

    @Bindable var viewModel: AppSettingsVM
    @Bindable var tabs: AppSettingsTabModel
    var onClose: () -> Void

    @State var resetSettingsCompletedAlert = false
    @State var closeView = false
    @State var appIcon: NSImage?
    @State var hasPlayTools: Bool?
    @State var hasAlias: Bool?

    @State private var currentTask = BlockingTask.none

    var body: some View {
        Group {
            switch tabs.tab {
            case .common:
                AppSettingsCommonPage(settings: viewModel.settings,
                                      info: viewModel.app.info,
                                      hasPlayTools: hasPlayTools ?? true,
                                      usesPlayTools: viewModel.app.usesPlayTools)
            case .compatibility:
                AppSettingsCompatibilityPage(settings: viewModel.settings,
                                             closeView: $closeView,
                                             hasPlayTools: $hasPlayTools,
                                             task: $currentTask,
                                             app: viewModel.app)
            case .account:
                AppSettingsAccountPage(settings: viewModel.settings,
                                       hasPlayTools: hasPlayTools)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            actionBar
        }
        .disabled(currentTask != .none)
        .onChange(of: resetSettingsCompletedAlert) {
            toasts.showToast(
                toastType: .notice,
                toastDetails: NSLocalizedString("settings.resetSettingsCompleted", comment: ""))
        }
        .onChange(of: closeView) {
            onClose()
        }
        .task(priority: .userInitiated) {
            appIcon = Cacher.shared.cachedIcon(bundleIdentifier: viewModel.app.info.bundleIdentifier)
        }
        .task(priority: .background) {
            hasPlayTools = viewModel.app.hasPlayTools()
            hasAlias = viewModel.app.hasAlias()
        }
        .frame(minWidth: 760, minHeight: 560)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(PreferenceToolbarConfigurator())
    }

    private var actionBar: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 12) {
                Button("settings.resetSettings") {
                    resetSettingsCompletedAlert.toggle()
                    viewModel.app.settings.reset()
                    closeView.toggle()
                }
                Spacer(minLength: 12)
                if viewModel.app.usesPlayTools {
                    Button("playapp.keymap") {
                        apps.keymapBundleID = viewModel.app.info.bundleIdentifier
                        closeView.toggle()
                    }
                }
                Button("button.OK") {
                    closeView.toggle()
                }
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
        }
        .background(.bar)
    }
}

struct AppSettingsCommonPage: View {
    @Bindable var settings: AppSettings
    var info: AppInfo
    var hasPlayTools: Bool
    var usesPlayTools: Bool

    @State var customWidth = 1920
    @State var customHeight = 1080
    @State var showResolutionWarning = false
    @State var customScaler = 2.0

    static var number: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .none
        return formatter
    }

    var body: some View {
        SettingsPage {
            if usesPlayTools {
                Section("settings.tab.km") {
                    keymapEnabled
                    keymapAuto
                    keymapScroll
                    keymapBuiltinMouse
                    keymapSensitivity
                    keymapScrollSpeed
                }
            }
            Section("settings.tab.graphics") {
                graphicsDevice
                graphicsResolution
                if usesPlayTools {
                    if settings.settings.resolution == 5 {
                        graphicsCustomWidth
                        graphicsCustomHeight
                    } else if settings.settings.resolution >= 2 && settings.settings.resolution <= 4 {
                        graphicsAspectRatio
                    } else if settings.settings.resolution == 6 {
                        graphicsResizableAspect
                        if settings.settings.resizableAspectRatioType == 1 {
                            graphicsCustomAspect
                        }
                    }
                    if settings.settings.playToolsOwnsWindow {
                        graphicsSmartAdaptShift
                    }
                    graphicsScaler
                } else if settings.settings.resolution == 6 {
                    graphicsResizableAspect
                    if settings.settings.resizableAspectRatioType == 1 {
                        graphicsCustomAspect
                    }
                }
                graphicsWindowFix
                graphicsWindowFixMethod
                graphicsOverrideFullScreen
                graphicsRotation
                if usesPlayTools && info[string: "NSCameraUsageDescription"] != nil {
                    graphicsCamera
                }
                if usesPlayTools {
                    graphicsDisableSleep
                    graphicsHideTitleBar
                    graphicsFloating
                }
            }
            Section("settings.tab.info") {
                infoDisplayName
                infoBundleName
                infoBundleIdentifier
                infoBundleVersion
                infoCategory
                infoExecutable
                infoMinimumOS
                infoPlayTools
                infoURL
                infoAlias
            }
        }
        .onAppear {
            customWidth = settings.settings.windowWidth
            customHeight = settings.settings.windowHeight
            customScaler = settings.settings.customScaler
        }
        .onChange(of: settings.settings.resolution) { setResolution() }
        .onChange(of: settings.settings.aspectRatio) { setResolution() }
        .onChange(of: customWidth) { setResolution() }
        .onChange(of: customHeight) { setResolution() }
        .onChange(of: customScaler) { setResolution() }
        .onChange(of: settings.settings.resizableAspectRatioType) { setAspectRatioForResizableWindow() }
    }
}

struct AppSettingsCompatibilityPage: View {
    @Environment(AppsVM.self) var apps

    @Bindable var settings: AppSettings
    @Binding var closeView: Bool
    @Binding var hasPlayTools: Bool?
    @Binding var task: BlockingTask
    var app: PlayApp
    var showsCategory = false

    @State var hasIntrospection: Bool
    @State var hasIosFrameworks: Bool
    @State var userDylibs: [URL] = []
    @State var showCustomPluginWarning = false
    @AppStorage("settings.customPluginsWarningShown") var hasShownCustomPluginWarning = false
    @State var applicationCategoryType: LSApplicationCategoryType
    @State var showLocationPicker = false

    init(settings: AppSettings,
         closeView: Binding<Bool>,
         hasPlayTools: Binding<Bool?>,
         task: Binding<BlockingTask>,
         app: PlayApp) {
        self.settings = settings
        _closeView = closeView
        _hasPlayTools = hasPlayTools
        _task = task
        self.app = app
        let lsEnvironment = app.info.lsEnvironment["DYLD_LIBRARY_PATH"] ?? ""
        _hasIntrospection = State(initialValue: lsEnvironment.contains(PlayApp.introspection))
        _hasIosFrameworks = State(initialValue: lsEnvironment.contains(PlayApp.iosFrameworks))
        _applicationCategoryType = State(initialValue: app.info.applicationCategoryType)
    }

    var body: some View {
        SettingsPage {
            Section("settings.tab.bypasses") {
                bypassJailbreak
                bypassIntrospection
                bypassFrameworks
                bypassMic
                bypassSleep
            }
            Section("settings.tab.misc") {
                if showsCategory {
                    applicationCategory
                }
                metalHUD
                powerPolicy
                fpsOverlay
                mockLocation
                lldb
                lldbTerminal
                rootWorkDir
                limitMotion
                ignoreUnityKeyboard
            }
            Section("settings.customPlugins.title") {
                ForEach(userDylibs, id: \.self) { dylib in
                    dylibRow(dylib)
                }
                addCustomPluginButton
            }
            Section("settings.group.playTools") {
                playToolsButton
            }
        }
        .onAppear { reloadUserDylibs() }
        .onChange(of: hasIntrospection) {
            task = .introspection
            Task {
                _ = await AppSigner.setDyldLibraryPath(app, enabled: hasIntrospection, path: PlayApp.introspection)
                task = .none
            }
        }
        .onChange(of: hasIosFrameworks) {
            task = .iosFrameworks
            Task {
                _ = await AppSigner.setDyldLibraryPath(app, enabled: hasIosFrameworks, path: PlayApp.iosFrameworks)
                task = .none
            }
        }
        .alert("settings.customPlugins.warningTitle", isPresented: $showCustomPluginWarning) {
            Button("button.Cancel", role: .cancel) {}
            Button("settings.customPlugins.warningConfirm", role: .destructive) {
                hasShownCustomPluginWarning = true
                selectAndAddDylib()
            }
        } message: {
            Text("settings.customPlugins.warningMessage")
        }
    }
}

struct AppSettingsAccountPage: View {
    @Bindable var settings: AppSettings
    var hasPlayTools: Bool?

    @State private var showPopover = false

    init(settings: AppSettings, hasPlayTools: Bool?) {
        self.settings = settings
        self.hasPlayTools = hasPlayTools
    }

    var body: some View {
        SettingsPage {
            Section("settings.group.playChain") {
                playChainEnabled
                playChainDebugging
            }
            Section("settings.group.discord") {
                discordEnabled
                discordActivityButton
            }
        }
    }

    private var missingPlayTools: Bool { !(hasPlayTools ?? true) }

    private var playChainEnabled: some View {
        CaptionedToggle(title: "settings.playChain.enable",
                        isOn: $settings.settings.playChain,
                        caption: missingPlayTools ? "settings.subtitle.needsPlayTools" : nil,
                        help: "settings.playChain.help")
    }

    private var playChainDebugging: some View {
        CaptionedToggle(title: "settings.playChain.debugging",
                        isOn: $settings.settings.playChainDebugging,
                        caption: playChainCaption)
    }

    private var playChainCaption: LocalizedStringKey? {
        if missingPlayTools { return "settings.subtitle.needsPlayTools" }
        if !settings.settings.playChain { return "settings.subtitle.needsPlayChain" }
        return nil
    }

    private var discordEnabled: some View {
        CaptionedToggle(title: "settings.toggle.discord",
                        isOn: $settings.settings.discordActivity.enable,
                        caption: missingPlayTools ? "settings.subtitle.needsPlayTools" : nil)
    }

    private var discordActivityButton: some View {
        VStack(alignment: .leading, spacing: 2) {
            Button("settings.button.discord") { showPopover = true }
                .disabled(missingPlayTools || !settings.settings.discordActivity.enable)
                .popover(isPresented: $showPopover, arrowEdge: .bottom) {
                Form {
                    LabeledContent("settings.text.applicationID") {
                        TextField("", text: $settings.settings.discordActivity.applicationID)
                    }
                    LabeledContent("settings.text.details") {
                        TextField("", text: $settings.settings.discordActivity.details)
                    }
                    .help("settings.text.details.help")
                    LabeledContent("settings.text.state") {
                        TextField("", text: $settings.settings.discordActivity.state)
                    }
                    .help("settings.text.state.help")
                    LabeledContent("settings.text.image") {
                        TextField("", text: $settings.settings.discordActivity.image)
                    }
                    .help("settings.text.image.help")
                    Button("settings.button.clearActivity") {
                        settings.settings.discordActivity = DiscordActivity()
                        showPopover = false
                    }
                    Button("button.OK") { showPopover = false }
                }
                .formStyle(.columns)
                .padding()
                .frame(width: 420)
            }
            if missingPlayTools {
                Text("settings.subtitle.needsPlayTools")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
