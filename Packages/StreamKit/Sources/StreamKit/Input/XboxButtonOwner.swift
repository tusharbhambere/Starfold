//
//  XboxButtonOwner.swift
//  StreamKit
//
//  Created by Jiawen Sun on 2026/11/13.
//

import GameController

public enum XboxButtonOwner: Sendable, Equatable {
    case stream
    case system
    case unknown
}

// STARFOLD_SDK26 is set when building with an Xcode 26 SDK, which lacks this API.
#if !os(tvOS) && !STARFOLD_SDK26
@available(macOS 27.0, iOS 27.0, visionOS 27.0, *)
extension XboxButtonOwner {
    init(inAppAction: GCControllerHomeButtonSettingsManager.InAppAction) {
        switch inAppAction {
        case .defer: self = .stream
        case .systemDefault: self = .system
        case .unavailable: self = .unknown
        #if os(macOS)
        case .disabled: self = .stream
        #endif
        @unknown default: self = .unknown
        }
    }
}
#endif
