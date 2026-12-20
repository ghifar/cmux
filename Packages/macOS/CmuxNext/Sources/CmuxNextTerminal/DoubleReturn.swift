import Foundation

/// Two separate Return presses within ``window``; a held key's repeats never count.
nonisolated struct DoubleReturn {
    static let window: TimeInterval = 2
    private var first: TimeInterval?

    /// Whether this press completes the pair.
    mutating func press(at time: TimeInterval, isRepeat: Bool) -> Bool {
        if isRepeat { return false }
        if let first, time - first <= Self.window { self.first = nil; return true }
        first = time
        return false
    }
}
