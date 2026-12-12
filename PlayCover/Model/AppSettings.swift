//
//  AppSettings.swift
//  PlayCover
//

import AppKit
import Foundation
import Observation
import UniformTypeIdentifiers

struct AppSettingsData: Codable {
    var bundleIdentifier: String = ""

    var keymapping = true
    var sensitivity: Float = 50

    var disableTimeout = false
    var displayRotation = 0
    var iosDeviceModel = "iPad13,8"
    var windowWidth = 1920
    var windowHeight = 1080
    var customScaler = 2.0
    var resolution = 1
    var aspectRatio = 1
    var notch: Bool = NSScreen.hasNotch()
    var bypass = false
    var discordActivity = DiscordActivity()
    var version = "3.0.0"
    var playChain = true
    var playChainDebugging = false
    var inverseScreenValues = false
    var metalHUD = false {
        didSet {
            let bundleIdentifier = bundleIdentifier
            let enabled = metalHUD
            Task {
                do {
                    try await Shell.setMetalHUD(bundleIdentifier, enabled: enabled)
                } catch {
                    Log.shared.error(error)
                }
            }
        }
    }
    var windowFixMethod = 0
    var injectIntrospection = false
    var rootWorkDir = true
    var noKMOnInput = true
    var enableScrollWheel = true
    /// Multiplier PlayTools applies to scroll-wheel movement. 4 matches the previous fixed speed.
    var scrollWheelSpeed: Float = 4
    var hideTitleBar = false
    var floatingWindow = false
    var checkMicPermissionSync = false
    var limitMotionUpdateFrequency = false
    var disableBuiltinMouse = false
    var resizableAspectRatioType = 0
    var resizableAspectRatioWidth = 0
    var resizableAspectRatioHeight = 0
    var blockSleepSpamming = false
    var ignoreUnityKeyboardInitializationError = false
    /// Asks PlayTools to unlock fixed-aspect iPhone apps for Smart Auto-Adapt and resizable windows.
    var sdkShift = false
    /// -1 automatic, -2 app default, otherwise 0/90/180/270.
    var cameraRotation = -1
    /// -1 automatic, 1 mirrored, 0 not mirrored.
    var cameraFrontMirror = -1
    var cameraBackMirror = -1
    var mockLocationEnabled = false
    var mockLocationLatitude = 39.9042
    var mockLocationLongitude = 116.4074
    var mockLocationName = ""
    /// 0 follow system, 1 report a cool device that is not in Low Power Mode, 2 report Low Power Mode.
    var powerStatePolicy = 1
    var fpsOverlay = false

    /// PlayTools owns the window in both the resizable mode and Smart Auto-Adapt.
    var playToolsOwnsWindow: Bool {
        resolution == 6 || resolution == 7
    }
    /// When true, PlayCover writes a full-screen declaration into the app before launch.
    var overrideFullScreen = false
    /// Original Info.plist values saved while the full-screen override is applied.
    var fullScreenOverrideStashed = false
    var stashedRequiresFullScreen: Bool?
    var stashedIpadOrientations: [String]?

    init() {}

    // handle old 2.x settings where PlayChain did not exist yet
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        bundleIdentifier = try container.decodeIfPresent(String.self, forKey: .bundleIdentifier) ?? ""
        keymapping = try container.decodeIfPresent(Bool.self, forKey: .keymapping) ?? true
        sensitivity = try container.decodeIfPresent(Float.self, forKey: .sensitivity) ?? 50
        disableTimeout = try container.decodeIfPresent(Bool.self, forKey: .disableTimeout) ?? false
        displayRotation = try container.decodeIfPresent(Int.self, forKey: .displayRotation) ?? 0
        iosDeviceModel = try container.decodeIfPresent(String.self, forKey: .iosDeviceModel) ?? "iPad13,8"
        windowWidth = try container.decodeIfPresent(Int.self, forKey: .windowWidth) ?? 1920
        windowHeight = try container.decodeIfPresent(Int.self, forKey: .windowHeight) ?? 1080
        customScaler = try container.decodeIfPresent(Double.self, forKey: .customScaler) ?? 2.0
        resolution = try container.decodeIfPresent(Int.self, forKey: .resolution) ?? 1
        aspectRatio = try container.decodeIfPresent(Int.self, forKey: .aspectRatio) ?? 1
        notch = try container.decodeIfPresent(Bool.self, forKey: .notch) ?? NSScreen.hasNotch()
        bypass = try container.decodeIfPresent(Bool.self, forKey: .bypass) ?? false
        discordActivity = try container.decodeIfPresent(DiscordActivity.self,
                                                        forKey: .discordActivity) ?? DiscordActivity()
        version = try container.decodeIfPresent(String.self, forKey: .version) ?? "3.0.0"
        playChain = try container.decodeIfPresent(Bool.self, forKey: .playChain) ?? true
        playChainDebugging = try container.decodeIfPresent(Bool.self, forKey: .playChainDebugging) ?? false
        inverseScreenValues = try container.decodeIfPresent(Bool.self, forKey: .inverseScreenValues) ?? false
        metalHUD = try container.decodeIfPresent(Bool.self, forKey: .metalHUD) ?? false
        windowFixMethod = try container.decodeIfPresent(Int.self, forKey: .windowFixMethod) ?? 0
        injectIntrospection = try container.decodeIfPresent(Bool.self, forKey: .injectIntrospection) ?? false
        rootWorkDir = try container.decodeIfPresent(Bool.self, forKey: .rootWorkDir) ?? true
        noKMOnInput = try container.decodeIfPresent(Bool.self, forKey: .noKMOnInput) ?? true
        enableScrollWheel = try container.decodeIfPresent(Bool.self, forKey: .enableScrollWheel) ?? true
        scrollWheelSpeed = try container.decodeIfPresent(Float.self, forKey: .scrollWheelSpeed) ?? 4
        hideTitleBar = try container.decodeIfPresent(Bool.self, forKey: .hideTitleBar) ?? false
        floatingWindow = try container.decodeIfPresent(Bool.self, forKey: .floatingWindow) ?? false
        checkMicPermissionSync = try container.decodeIfPresent(Bool.self, forKey: .checkMicPermissionSync) ?? false
        limitMotionUpdateFrequency = try container.decodeIfPresent(Bool.self,
                                                                   forKey: .limitMotionUpdateFrequency) ?? false
        disableBuiltinMouse = try container.decodeIfPresent(Bool.self, forKey: .disableBuiltinMouse) ?? false
        resizableAspectRatioType = try container.decodeIfPresent(Int.self, forKey: .resizableAspectRatioType) ?? 0
        resizableAspectRatioWidth = try container.decodeIfPresent(Int.self, forKey: .resizableAspectRatioWidth) ?? 0
        resizableAspectRatioHeight = try container.decodeIfPresent(Int.self, forKey: .resizableAspectRatioHeight) ?? 0
        blockSleepSpamming = try container.decodeIfPresent(Bool.self, forKey: .blockSleepSpamming) ?? false
        ignoreUnityKeyboardInitializationError = try container.decodeIfPresent(
            Bool.self, forKey: .ignoreUnityKeyboardInitializationError) ?? false
        sdkShift = try container.decodeIfPresent(Bool.self, forKey: .sdkShift) ?? false
        cameraRotation = try container.decodeIfPresent(Int.self, forKey: .cameraRotation) ?? -1
        cameraFrontMirror = try container.decodeIfPresent(Int.self, forKey: .cameraFrontMirror) ?? -1
        cameraBackMirror = try container.decodeIfPresent(Int.self, forKey: .cameraBackMirror) ?? -1
        mockLocationEnabled = try container.decodeIfPresent(Bool.self, forKey: .mockLocationEnabled) ?? false
        mockLocationLatitude = try container.decodeIfPresent(Double.self, forKey: .mockLocationLatitude) ?? 39.9042
        mockLocationLongitude = try container.decodeIfPresent(Double.self, forKey: .mockLocationLongitude) ?? 116.4074
        mockLocationName = try container.decodeIfPresent(String.self, forKey: .mockLocationName) ?? ""
        powerStatePolicy = try container.decodeIfPresent(Int.self, forKey: .powerStatePolicy) ?? 1
        fpsOverlay = try container.decodeIfPresent(Bool.self, forKey: .fpsOverlay) ?? false
        overrideFullScreen = try container.decodeIfPresent(Bool.self, forKey: .overrideFullScreen) ?? false
        fullScreenOverrideStashed = try container.decodeIfPresent(Bool.self,
                                                                  forKey: .fullScreenOverrideStashed) ?? false
        stashedRequiresFullScreen = try container.decodeIfPresent(Bool.self, forKey: .stashedRequiresFullScreen)
        stashedIpadOrientations = try container.decodeIfPresent([String].self, forKey: .stashedIpadOrientations)
    }
}

@Observable
class AppSettings {
    static var appSettingsDir: URL {
        let settingsFolder =
            PlayTools.playCoverContainer.appendingPathComponent("App Settings")
        if !FileManager.default.fileExists(atPath: settingsFolder.path) {
            do {
                try FileManager.default.createDirectory(at: settingsFolder,
                                                        withIntermediateDirectories: true,
                                                        attributes: [:])
            } catch {
                Log.shared.error(error)
            }
        }
        return settingsFolder
    }

    @ObservationIgnored let info: AppInfo
    @ObservationIgnored let settingsUrl: URL
    var openWithLLDB: Bool = false
    var openLLDBWithTerminal: Bool = true
    @ObservationIgnored private var suppressPersistence = false
    @ObservationIgnored private var encodeTask: Task<Void, Never>?
    var settings: AppSettingsData {
        didSet {
            guard !suppressPersistence else { return }
            scheduleEncode()
        }
    }

    init(_ info: AppInfo) {
        self.info = info
        settingsUrl = AppSettings.appSettingsDir.appendingPathComponent(info.bundleIdentifier)
                                                .appendingPathExtension("plist")
        var defaults = AppSettingsData()
        defaults.bundleIdentifier = info.bundleIdentifier
        settings = defaults
        if !decode() {
            preserveUnreadableSettingsIfPresent()
            encode()
        }

        if settings.bundleIdentifier != info.bundleIdentifier {
            settings.bundleIdentifier = info.bundleIdentifier
        }
    }

    public func sync() {
        var updatedSettings = settings
        updatedSettings.notch = NSScreen.hasNotch()
        if updatedSettings.resolution == 1 {
            let resolution = AppSettings.autoResolution()
            updatedSettings.windowWidth = resolution.width
            updatedSettings.windowHeight = resolution.height
        }
        settings = updatedSettings
    }

    static func autoResolution() -> (width: Int, height: Int) {
        let width = Int(NSScreen.main?.frame.width ?? 1920)
        let height = Int(NSScreen.main?.frame.height ?? 1080)
        let wFloat = Float(width)
        let hFloat = Float(height)
        if NSScreen.hasNotch() && (hFloat/wFloat)*16.0 > 10.3 && (hFloat/wFloat)*16.0 < 10.4 {
            return (width, Int((wFloat / 16) * 10))
        } else {
            return (width, height)
        }
    }

    public func reset() {
        var defaults = AppSettingsData()
        defaults.bundleIdentifier = info.bundleIdentifier
        settings = defaults
    }

    @discardableResult
    public func decode() -> Bool {
        do {
            let data = try Data(contentsOf: settingsUrl)
            let decoded = try PropertyListDecoder().decode(AppSettingsData.self, from: data)
            suppressPersistence = true
            settings = decoded
            suppressPersistence = false
            return true
        } catch {
            suppressPersistence = false
            if FileManager.default.fileExists(atPath: settingsUrl.path) {
                Log.shared.log(
                    "App settings decode failed for \(info.bundleIdentifier): \(error.localizedDescription)",
                    isError: true
                )
            }
            return false
        }
    }

    /// Writes the latest values immediately. Closing the window must not drop a drag that is still waiting.
    public func flushPendingSave() {
        encodeTask?.cancel()
        encodeTask = nil
        guard !suppressPersistence else { return }
        encode()
    }

    private func scheduleEncode() {
        encodeTask?.cancel()
        encodeTask = Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(60))
            guard !Task.isCancelled else { return }
            self.encode()
        }
    }

    @discardableResult
    public func encode() -> Bool {
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .xml

        do {
            let data = try encoder.encode(settings)
            try data.write(to: settingsUrl, options: .atomic)
            return true
        } catch {
            Log.shared.log(
                "App settings write failed for \(info.bundleIdentifier): \(error.localizedDescription)",
                isError: true
            )
            return false
        }
    }

    private func preserveUnreadableSettingsIfPresent() {
        let fileManager = FileManager.default
        guard fileManager.fileExists(atPath: settingsUrl.path) else { return }
        let backupURL = settingsUrl.deletingPathExtension().appendingPathExtension("invalid.plist")
        do {
            try? fileManager.removeItem(at: backupURL)
            try fileManager.copyItem(at: settingsUrl, to: backupURL)
            Log.shared.log("Preserved unreadable app settings at \(backupURL.path)", isError: true)
        } catch {
            Log.shared.log(
                "Failed to preserve unreadable app settings for \(info.bundleIdentifier): " +
                    error.localizedDescription,
                isError: true
            )
        }
    }
}

enum SettingsLayer: String, CaseIterable, Sendable {
    case common
    case compatibility
    case account
}

enum SettingsScope: String, Sendable {
    case perApp
    case global
}

/// Which controls sit in each settings layer. Views and tests share this list.
enum SettingsPlacement {
    static let layers = SettingsLayer.allCases

    static func controls(scope: SettingsScope, layer: SettingsLayer) -> [String] {
        switch (scope, layer) {
        case (.perApp, .common):
            return ["keymap", "graphics", "info"]
        case (.global, .common):
            return ["updates", "installDefaults"]
        case (.perApp, .compatibility):
            return ["bypass", "debug", "plugins", "metal", "frameworks"]
        case (.global, .compatibility):
            return ["playToolsPrompt", "playToolsDefault"]
        case (.perApp, .account):
            return ["playChain", "discord"]
        case (.global, .account):
            return ["keyCover", "uninstallCleanup"]
        }
    }
}

extension NSScreen {
    public static func hasNotch() -> Bool {
        guard #available(macOS 12, *) else { return false }
        // check if any of the connected screens contains a notch
        return NSScreen.screens.contains { $0.safeAreaInsets.top != 0 }
    }

    private static func getMacModel() -> String? {
        let service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPlatformExpertDevice"))
        var modelIdentifier: String?

        if let modelData = IORegistryEntryCreateCFProperty(service, "model" as CFString, kCFAllocatorDefault, 0)
            .takeRetainedValue() as? Data {
            let truncated = Data(modelData.prefix { $0 != 0 })
            modelIdentifier = String(bytes: truncated, encoding: .utf8)
        }
        IOObjectRelease(service)
        return modelIdentifier
    }
}
