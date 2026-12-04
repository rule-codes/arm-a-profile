public import ARM_Shims

extension ARM.A.Profile.Timestamp {

    public struct Read: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.A.Profile.Timestamp.Read {

    @inline(always)
    public func physical() -> CPU.Timestamp {
        .init(swift_arm_timestamp_physical_v1())
    }
}
