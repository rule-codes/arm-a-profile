import Binary
import Testing

@testable import ARM_A_Profile

enum `ARM Boundary Tests` {}

extension `ARM Boundary Tests` {
    @Suite
    struct `ARM counter boundaries` {
        @Test
        func `frequencies order across the full range`() {
            let zero: ARM.A.Profile.Counter.Frequency = 0
            let maximum = ARM.A.Profile.Counter.Frequency(UInt64.max)
            #expect(zero < maximum)
            #expect(!(maximum < maximum))
            #expect(maximum.rawValue == UInt64.max)
        }

        @Test
        func `raw and literal construction agree`() {
            let literal: ARM.A.Profile.Counter.Value = 42
            #expect(literal == ARM.A.Profile.Counter.Value(rawValue: 42))
            #expect(literal == ARM.A.Profile.Counter.Value(42))
        }

        @Test
        func `system registers are distinct`() {
            let registers: Set<ARM.A.Profile.Register.System> = [.frequency, .physical, .virtual]
            #expect(registers.count == 3)
        }

        @Test
        func `a counter serializes to its eight raw bytes`() {
            #expect(ARM.A.Profile.Counter.Frequency(0).bytes.count == 8)
            #expect(ARM.A.Profile.Counter.Value(UInt64.max).bytes.count == 8)
            #expect(ARM.A.Profile.Counter.Frequency(1).bytes != ARM.A.Profile.Counter.Frequency(256).bytes)
            #expect(ARM.A.Profile.Counter.Frequency(7).bytes == ARM.A.Profile.Counter.Frequency(7).bytes)
        }
    }
}
