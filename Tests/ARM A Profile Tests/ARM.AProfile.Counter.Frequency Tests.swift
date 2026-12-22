import Testing

@testable import ARM_A_Profile

enum `ARM.AProfile.Counter.Frequency Tests` {}

extension `ARM.AProfile.Counter.Frequency Tests` {
    @Suite struct Test {
        @Test func `preserves its raw frequency`() {
            let frequency = ARM.AProfile.Counter.Frequency(24_000_000)

            #expect(frequency.rawValue == 24_000_000)
        }
    }
}
