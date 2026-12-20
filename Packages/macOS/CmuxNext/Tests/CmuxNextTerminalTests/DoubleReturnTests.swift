import Testing
@testable import CmuxNextTerminal

@Suite struct DoubleReturnTests {
    @Test func twoSeparatePressesCompleteThePair() {
        var keys = DoubleReturn()
        #expect(!keys.press(at: 10, isRepeat: false))
        #expect(!keys.press(at: 10.1, isRepeat: true)) // a held key
        #expect(keys.press(at: 11, isRepeat: false))
        #expect(!keys.press(at: 11.1, isRepeat: false)) // starts a new pair
        #expect(!keys.press(at: 14, isRepeat: false)) // too late
    }
}
