import ARM_A_Profile
import CPU
import Testing

@Suite struct `ARM.AProfile.Register Tests` {
    #if arch(arm64) || arch(arm)
        @Test func `the frequency register holds the counter's rate`() {
            #expect(ARM.AProfile.Register.frequency().rawValue > 0)
        }

        @Test func `the counter registers do not run backwards`() {
            #if !canImport(Darwin)
                let physical = ARM.AProfile.Register.physical().rawValue
                #expect(ARM.AProfile.Register.physical().rawValue >= physical)
            #endif
            let virtual = ARM.AProfile.Register.virtual().rawValue

            #expect(ARM.AProfile.Register.virtual().rawValue >= virtual)
        }

        #if !canImport(Darwin)
            @Test func `the physical timestamp does not run backwards`() {
                let first = ARM.AProfile.Timestamp.read.physical()

                #expect(ARM.AProfile.Timestamp.read.physical().rawValue >= first.rawValue)
            }
        #endif
    #else
        @Test func `without ARM every counter register reads zero`() {
            #expect(ARM.AProfile.Register.frequency().rawValue == 0)
            #expect(ARM.AProfile.Register.physical().rawValue == 0)
            #expect(ARM.AProfile.Register.virtual().rawValue == 0)
        }

        @Test func `without ARM the physical timestamp reads zero`() {
            #expect(ARM.AProfile.Timestamp.read.physical() == CPU.Timestamp(0))
        }
    #endif
}
