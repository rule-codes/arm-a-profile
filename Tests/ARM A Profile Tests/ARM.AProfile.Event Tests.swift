import ARM_A_Profile
import Testing

@Suite struct `ARM.AProfile.Event Tests` {
    @Test func `a wait after a sent event returns`() {
        let before = ARM.AProfile.Register.virtual().rawValue
        ARM.AProfile.Event.send()
        ARM.AProfile.Event.wait()

        #expect(ARM.AProfile.Register.virtual().rawValue >= before)
    }

    @Test func `a wait after a local event returns`() {
        let before = ARM.AProfile.Register.virtual().rawValue
        ARM.AProfile.Event.send.local()
        ARM.AProfile.Event.wait()

        #expect(ARM.AProfile.Register.virtual().rawValue >= before)
    }

    #if !canImport(Darwin)
        @Test func `a wait for an interrupt returns at the next tick`() {
            let before = ARM.AProfile.Register.virtual().rawValue
            ARM.AProfile.Event.wait.interrupt()

            #expect(ARM.AProfile.Register.virtual().rawValue >= before)
        }
    #endif
}
