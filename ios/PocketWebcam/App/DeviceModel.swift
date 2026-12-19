import Foundation
import UIKit

/// The phone's model name ("iPhone 15 Pro Max"), used as the default name the computer shows.
///
/// Since iOS 16, `UIDevice.current.name` is just "iPhone" for apps without a special entitlement,
/// so every phone looked the same in the desktop app. The hardware identifier ("iPhone16,2") is
/// still readable, and maps to the marketing name. Unknown (newer) identifiers fall back to the
/// system name, so nothing breaks when Apple ships a new model.
enum DeviceModel {
    /// Hardware identifiers for every iPhone that runs iOS 17 or later (the deployment target).
    static let names: [String: String] = [
        "iPhone11,2": "iPhone XS", "iPhone11,4": "iPhone XS Max", "iPhone11,6": "iPhone XS Max",
        "iPhone11,8": "iPhone XR",
        "iPhone12,1": "iPhone 11", "iPhone12,3": "iPhone 11 Pro", "iPhone12,5": "iPhone 11 Pro Max",
        "iPhone12,8": "iPhone SE",
        "iPhone13,1": "iPhone 12 mini", "iPhone13,2": "iPhone 12", "iPhone13,3": "iPhone 12 Pro",
        "iPhone13,4": "iPhone 12 Pro Max",
        "iPhone14,4": "iPhone 13 mini", "iPhone14,5": "iPhone 13", "iPhone14,2": "iPhone 13 Pro",
        "iPhone14,3": "iPhone 13 Pro Max", "iPhone14,6": "iPhone SE",
        "iPhone14,7": "iPhone 14", "iPhone14,8": "iPhone 14 Plus", "iPhone15,2": "iPhone 14 Pro",
        "iPhone15,3": "iPhone 14 Pro Max",
        "iPhone15,4": "iPhone 15", "iPhone15,5": "iPhone 15 Plus", "iPhone16,1": "iPhone 15 Pro",
        "iPhone16,2": "iPhone 15 Pro Max",
        "iPhone17,3": "iPhone 16", "iPhone17,4": "iPhone 16 Plus", "iPhone17,1": "iPhone 16 Pro",
        "iPhone17,2": "iPhone 16 Pro Max", "iPhone17,5": "iPhone 16e",
    ]

    /// "iPhone16,2" on a device; the simulated model's identifier in the simulator.
    static var identifier: String {
        if let simulated = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] {
            return simulated
        }
        var info = utsname()
        uname(&info)
        return withUnsafeBytes(of: &info.machine) { raw in
            String(decoding: raw.prefix(while: { $0 != 0 }), as: UTF8.self)
        }
    }

    /// The model name for `identifier`, or `fallback` for an identifier we don't know yet.
    static func name(for identifier: String, fallback: String) -> String {
        names[identifier] ?? fallback
    }

    /// Default name for this phone: the user's own device name if iOS shares it (older iOS or the
    /// entitlement), otherwise the model name.
    static var defaultName: String {
        let system = UIDevice.current.name
        let generic = system == UIDevice.current.model  // "iPhone"
        return generic ? name(for: identifier, fallback: system) : system
    }
}
