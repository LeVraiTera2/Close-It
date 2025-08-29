import Foundation

/// Provides current date in Europe/Paris timezone.
struct ParisClock {
    static func today() -> Date {
        let tz = TimeZone(identifier: "Europe/Paris")!
        let now = Date()
        let seconds = TimeInterval(tz.secondsFromGMT(for: now))
        let local = Date(timeInterval: seconds - TimeInterval(TimeZone.current.secondsFromGMT(for: now)), since: now)
        return Calendar(identifier: .gregorian).startOfDay(for: local)
    }
}
