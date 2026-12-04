public import ARM_Shims

extension ARM.A.Profile.Event {

    public struct Wait: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.A.Profile.Event.Wait {

    @inline(always)
    public func callAsFunction() {
        swift_arm_event_wait_v1()
    }

    @inline(always)
    public func interrupt() {
        swift_arm_event_wait_interrupt_v1()
    }
}
