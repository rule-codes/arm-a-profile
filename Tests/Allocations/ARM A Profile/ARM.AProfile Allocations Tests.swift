#if (os(macOS) || os(Linux)) && !DEBUG
    import ARM_A_Profile
    import Benchmark
    import Testing

    extension Allocations {
        @Test(.timeLimit(.minutes(1)))
        func `ARM.AProfile.Event.Send sends an event`() {
            let send = ARM.AProfile.Event.send
            Self.record("ARM.AProfile.Event.Send.callAsFunction()", expected: 0) { Benchmark.consume(send()) }
        }

        @Test
        func `ARM.AProfile.Event.Send sends a local event`() {
            let send = ARM.AProfile.Event.send
            Self.record("ARM.AProfile.Event.Send.local()", expected: 0) { Benchmark.consume(send.local()) }
        }

        @Test
        func `ARM.AProfile.Event.Wait waits for an event`() {
            let send = ARM.AProfile.Event.send
            let wait = ARM.AProfile.Event.wait
            Self.record("ARM.AProfile.Event.Wait.callAsFunction()", expected: 0) {
                send.local()
                Benchmark.consume(wait())
            }
        }

        @Test
        func `ARM.AProfile.Event.Wait waits for an interrupt`() {
            let wait = ARM.AProfile.Event.wait
            #if !canImport(Darwin)
                Self.record("ARM.AProfile.Event.Wait.interrupt()", expected: 0) { Benchmark.consume(wait.interrupt()) }
            #endif
        }

        @Test
        func `ARM.AProfile.Timestamp.Read reads the physical count`() {
            let read = ARM.AProfile.Timestamp.read
            #if !canImport(Darwin)
                Self.record("ARM.AProfile.Timestamp.Read.physical()", expected: 0) { Benchmark.consume(read.physical()) }
            #endif
        }
    }
#endif
