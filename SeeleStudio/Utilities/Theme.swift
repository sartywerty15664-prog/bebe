import SwiftUI

extension Color {
    static let seeleBackground = Color(red: 0.035, green: 0.045, blue: 0.055)
    static let seelePanel = Color(red: 0.085, green: 0.10, blue: 0.115)
    static let seeleAccent = Color(red: 0.40, green: 0.94, blue: 0.76)
}

extension TimeInterval {
    var clockString: String {
        guard isFinite && self >= 0 else { return "0:00" }
        let total = Int(self)
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
