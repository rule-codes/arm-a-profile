#if (os(macOS) || os(Linux)) && !DEBUG
    import ARM_A_Profile
    import Benchmark
    import Testing

    extension Allocations {
        @Test(.timeLimit(.minutes(1)))
        func `ARM.A.Profile.Event.Send sends an event`() {
            let send = ARM.A.Profile.Event.send
            Self.record("ARM.A.Profile.Event.Send.callAsFunction()", expected: 0) { Benchmark.consume(send()) }
        }

        @Test
        func `ARM.A.Profile.Event.Send sends a local event`() {
            let send = ARM.A.Profile.Event.send
            Self.record("ARM.A.Profile.Event.Send.local()", expected: 0) { Benchmark.consume(send.local()) }
        }

        @Test
        func `ARM.A.Profile.Event.Wait waits for an event`() {
            let send = ARM.A.Profile.Event.send
            let wait = ARM.A.Profile.Event.wait
            Self.record("ARM.A.Profile.Event.Wait.callAsFunction()", expected: 0) {
                send.local()
                Benchmark.consume(wait())
            }
        }

        @Test
        func `ARM.A.Profile.Event.Wait waits for an interrupt`() {
            let wait = ARM.A.Profile.Event.wait
            Self.record("ARM.A.Profile.Event.Wait.interrupt()", expected: 0) { Benchmark.consume(wait.interrupt()) }
        }

        @Test
        func `ARM.A.Profile.Timestamp.Read reads the physical count`() {
            let read = ARM.A.Profile.Timestamp.read
            Self.record("ARM.A.Profile.Timestamp.Read.physical()", expected: 0) { Benchmark.consume(read.physical()) }
        }
    }
#endif
