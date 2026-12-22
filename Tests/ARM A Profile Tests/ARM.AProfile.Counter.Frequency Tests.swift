import ARM_A_Profile
import Testing

@Suite struct `ARM.AProfile.Counter.Frequency Tests` {
    @Test func `preserves its raw frequency`() {
        let frequency = ARM.AProfile.Counter.Frequency(24_000_000)

        #expect(frequency.rawValue == 24_000_000)
        #expect(ARM.AProfile.Counter.Frequency(rawValue: 24_000_000) == frequency)
    }
}
