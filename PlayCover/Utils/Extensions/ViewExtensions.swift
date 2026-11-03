//
//  ViewExtensions.swift
//  PlayCover
//

import SwiftUI

extension View {
    func toastOverlay<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        #if compiler(>=6.2)
        if #available(macOS 26.0, *) {
            return self.safeAreaBar(edge: .bottom, content: content)
        }
        #endif
        return self.overlay(content: content)
    }

    func toastBackground() -> some View {
        let view = self
            .padding()
            .frame(maxWidth: .infinity)

        // provide default padding for older systems, but for those with liquid glass available, add proper padding to
        // left, right, and bottom to ensure that the distance from the edges of the app are consistent and equal
        #if compiler(>=6.2)
        if #available(macOS 26.0, *) {
            return view.glassEffect(.regular, in: .containerRelative)
                .padding(ToastView.toastGlassPadding)
                .padding(.top)
        }
        #endif
        return view.background(.regularMaterial, in: .containerRelative)
            .padding()
    }

    /// Native Liquid Glass on macOS 26, and the previous material on older systems.
    func playCoverGlassSurface(cornerRadius: CGFloat = 12) -> some View {
        #if compiler(>=6.2)
        if #available(macOS 26.0, *) {
            return self.glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
        }
        #endif
        return self.background(.regularMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

/// Keeps a settings window on the system preference toolbar (icon above a full title).
/// A sheet never gets that toolbar: SwiftUI gives sheets a compact toolbar and clips tab titles to "…".
struct PreferenceToolbarConfigurator: NSViewRepresentable {
    var pinnedTitle: String?

    func makeNSView(context: Context) -> NSView {
        let anchor = PreferenceToolbarAnchor()
        anchor.pinnedTitle = pinnedTitle
        return anchor
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        guard let anchor = nsView as? PreferenceToolbarAnchor else { return }
        anchor.pinnedTitle = pinnedTitle
        anchor.apply()
        anchor.bindPinnedTitle()
        if anchor.window == nil {
            DispatchQueue.main.async {
                anchor.apply()
                anchor.bindPinnedTitle()
            }
        }
    }
}

final class PreferenceToolbarAnchor: NSView {
    var pinnedTitle: String?
    private var titleObservation: NSKeyValueObservation?

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        apply()
        bindPinnedTitle()
    }

    override func layout() {
        super.layout()
        apply()
    }

    override func hitTest(_ point: NSPoint) -> NSView? {
        nil
    }

    deinit {
        titleObservation?.invalidate()
    }

    /// SwiftUI 的设置场景会把窗口标题改成当前标签。这里把它钉回指定标题。
    func bindPinnedTitle() {
        guard pinnedTitle != nil, window != nil else {
            titleObservation?.invalidate()
            titleObservation = nil
            return
        }
        guard titleObservation == nil, let window else { return }
        titleObservation = window.observe(\.title, options: [.new]) { [weak self] _, _ in
            MainActor.assumeIsolated {
                self?.apply()
            }
        }
    }

    func apply() {
        guard let window else { return }
        if window.toolbarStyle != .preference {
            window.toolbarStyle = .preference
        }
        window.titleVisibility = .visible
        if let pinnedTitle, window.title != pinnedTitle {
            window.title = pinnedTitle
        }
        guard let toolbar = window.toolbar else { return }
        if toolbar.displayMode != .iconAndLabel {
            toolbar.displayMode = .iconAndLabel
        }
        if toolbar.allowsUserCustomization {
            toolbar.allowsUserCustomization = false
        }
    }
}

/// Selected labels stay in the primary color on Liquid Glass. The accent-derived
/// white or black was chosen for a solid fill, and it disappears once the fill
/// is a glass plate.
func playCoverSelectionForeground(isSelected: Bool, legacy: Color) -> Color {
    guard isSelected else { return .primary }
    #if compiler(>=6.2)
    if #available(macOS 26.0, *) {
        return .primary
    }
    #endif
    return legacy
}

struct PlayCoverSelectionMark: View {
    var isSelected: Bool
    var fallback: Color
    var cornerRadius: CGFloat = 8

    var body: some View {
        if isSelected {
            #if compiler(>=6.2)
            if #available(macOS 26.0, *) {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.clear)
                    .glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
                    .allowsHitTesting(false)
            } else {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fallback)
                    .brightness(-0.2)
                    .allowsHitTesting(false)
            }
            #else
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(fallback)
                .brightness(-0.2)
                .allowsHitTesting(false)
            #endif
        }
    }
}
