import Foundation

/// Utility to compute percentage with rounding and zero division safety.
struct PercentageFormatter {
    static func percentage(_ part: Int, total: Int) -> Int {
        guard total > 0 else { return 0 }
        return Int((Double(part) / Double(total) * 100).rounded())
    }
}
