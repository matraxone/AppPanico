import Foundation
import SwiftUI

/// App-wide state: phone number and shared storage manager.
final class AppState: ObservableObject {
    static let shared = AppState()

    @Published var phoneNumber: String
    let storage = StorageManager()

    private init() {
        // Default phone number; change before release if needed.
        self.phoneNumber = "0123456789"
    }
}
