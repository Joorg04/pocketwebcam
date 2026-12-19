import XCTest
@testable import PocketWebcam

/// The computer shows the phone's model name, since iOS only tells apps "iPhone".
final class DeviceModelTests: XCTestCase {
    func testKnownIdentifiersMapToModelNames() {
        XCTAssertEqual(DeviceModel.name(for: "iPhone16,2", fallback: "iPhone"), "iPhone 15 Pro Max")
        XCTAssertEqual(DeviceModel.name(for: "iPhone17,5", fallback: "iPhone"), "iPhone 16e")
        XCTAssertEqual(DeviceModel.name(for: "iPhone11,8", fallback: "iPhone"), "iPhone XR")
    }

    func testUnknownIdentifierFallsBack() {
        XCTAssertEqual(DeviceModel.name(for: "iPhone99,1", fallback: "iPhone"), "iPhone")
    }

    func testEveryNameIsAnIPhone() {
        for (id, name) in DeviceModel.names {
            XCTAssertTrue(id.hasPrefix("iPhone"), id)
            XCTAssertTrue(name.hasPrefix("iPhone "), name)
        }
    }

    func testIdentifierIsReadable() {
        XCTAssertFalse(DeviceModel.identifier.isEmpty)
    }
}
