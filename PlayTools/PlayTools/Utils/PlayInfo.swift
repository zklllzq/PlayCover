//
//  PlayInformation.swift
//  PlayTools
//

import Foundation
import ObjectiveC

class PlayInfo: NSObject {
    static var isLauncherInstalled: Bool {
        return AKInterface.shared!
            .urlForApplicationWithBundleIdentifier("io.playcover.PlayCover") != nil
    }

    @objc static var isUnrealEngine: Bool {
        let appFolder = Bundle.main.bundleURL
        let ueFiles: [URL] = [
            appFolder.appendingPathComponent("ue4commandline.txt"),
            appFolder.appendingPathComponent("uecommandline.txt")
        ]

        for ueFile in ueFiles where FileManager.default.fileExists(atPath: ueFile.path) {
            return true
        }
        return false
    }

    private static var powerStateHooksInstalled = false

    /// Policy 1 reports a cool device that is not in Low Power Mode. Policy 2 reports Low Power Mode.
    /// Policy 0 leaves the process values unchanged.
    @objc static func installPowerStateHooksIfNeeded() {
        let policy = PlaySettings.shared.powerStatePolicy
        guard !powerStateHooksInstalled, policy == 1 || policy == 2 else {
            return
        }
        powerStateHooksInstalled = true
        let baseClass: AnyClass = ProcessInfo.self
        let runtimeClass: AnyClass = type(of: ProcessInfo.processInfo)
        let targetClasses: [AnyClass] = runtimeClass === baseClass ? [baseClass] : [baseClass, runtimeClass]
        if policy == 1 {
            replaceInstanceMethod(on: targetClasses,
                                  selector: #selector(getter: ProcessInfo.thermalState),
                                  with: #selector(ProcessInfo.pt_spoofedThermalState),
                                  sourceClass: baseClass)
            replaceInstanceMethod(on: targetClasses,
                                  selector: #selector(getter: ProcessInfo.isLowPowerModeEnabled),
                                  with: #selector(ProcessInfo.pt_spoofedLowPowerOff),
                                  sourceClass: baseClass)
        } else {
            replaceInstanceMethod(on: targetClasses,
                                  selector: #selector(getter: ProcessInfo.isLowPowerModeEnabled),
                                  with: #selector(ProcessInfo.pt_spoofedLowPowerOn),
                                  sourceClass: baseClass)
        }
    }

    private static func replaceInstanceMethod(on targetClasses: [AnyClass],
                                              selector: Selector,
                                              with replacement: Selector,
                                              sourceClass: AnyClass) {
        guard let hook = class_getInstanceMethod(sourceClass, replacement) else { return }
        let implementation = method_getImplementation(hook)
        let types = method_getTypeEncoding(hook)
        for cls in targetClasses {
            let existing = class_getInstanceMethod(cls, selector).flatMap { method_getTypeEncoding($0) }
            class_replaceMethod(cls, selector, implementation, existing ?? types)
        }
    }
}

extension ProcessInfo {
    @objc open var isMacCatalystApp: Bool {
        return false
    }
    @objc open var isiOSAppOnMac: Bool {
        return true
    }
    @objc fileprivate func pt_spoofedThermalState() -> ProcessInfo.ThermalState {
        .nominal
    }
    @objc fileprivate func pt_spoofedLowPowerOff() -> Bool {
        false
    }
    @objc fileprivate func pt_spoofedLowPowerOn() -> Bool {
        true
    }
}
