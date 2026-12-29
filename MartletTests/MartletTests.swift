import Foundation
import Testing
@testable import Martlet

@Suite("Martlet smoke tests")
struct MartletTests {
    @Test func `app bundle identifier matches expected macOS identifier`() {
        #expect(Bundle.main.bundleIdentifier == "com.priyans.Martlet")
    }
}
