public import ARM_Shims

extension ARM.AProfile.Event {

    public struct Wait: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.AProfile.Event.Wait {

    @inline(always)
    public func callAsFunction() {
        swift_arm_event_wait_v1()
    }

    @inline(always)
    public func interrupt() {
        swift_arm_event_wait_interrupt_v1()
    }
}

extension ARM.AProfile.Event.Wait: Swift.Equatable {}
extension ARM.AProfile.Event.Wait: Swift.Hashable {}
