public import ARM_Shims

extension ARM.AProfile.Event {

    public struct Send: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.AProfile.Event.Send {

    @inline(always)
    public func callAsFunction() {
        swift_arm_event_send_v1()
    }

    @inline(always)
    public func local() {
        swift_arm_event_send_local_v1()
    }
}

extension ARM.AProfile.Event.Send: Swift.Equatable {}
extension ARM.AProfile.Event.Send: Swift.Hashable {}
