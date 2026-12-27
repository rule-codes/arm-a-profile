import ARM_A_Profile
import CPU
import Testing

@Suite struct `ARM.AProfile.Register Tests` {
    #if arch(arm64) || arch(arm)
        @Test func `the frequency register holds the counter's rate`() {
            #expect(ARM.AProfile.Register.frequency().rawValue > 0)
        }

        @Test func `the virtual counter register does not run backwards`() {
            let virtual = ARM.AProfile.Register.virtual().rawValue

            #expect(ARM.AProfile.Register.virtual().rawValue >= virtual)
        }
    #else
        @Test func `without ARM every counter register reads zero`() {
            #expect(ARM.AProfile.Register.frequency().rawValue == 0)
            #expect(ARM.AProfile.Register.virtual().rawValue == 0)
        }
    #endif

    @Test func `a process of an operating system gets no physical counter and is not stopped`() {
        #expect(ARM.AProfile.Register.physical() == nil)
        #expect(ARM.AProfile.Timestamp.read.physical() == nil)
    }
}
