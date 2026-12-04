import Testing

@testable import ARM_A_Profile

enum `ARM.A.Profile.Counter.Frequency Tests` {}

extension `ARM.A.Profile.Counter.Frequency Tests` {
    @Suite struct Test {
        @Test func `preserves its raw frequency`() {
            let frequency = ARM.A.Profile.Counter.Frequency(24_000_000)

            #expect(frequency.rawValue == 24_000_000)
        }
    }
}
