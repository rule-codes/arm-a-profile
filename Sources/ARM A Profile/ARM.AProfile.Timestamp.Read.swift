public import ARM_Shims

extension ARM.AProfile.Timestamp {

    public struct Read: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.AProfile.Timestamp.Read {

    @inline(always)
    public func physical() -> CPU.Timestamp {
        .init(swift_arm_timestamp_physical_v1())
    }
}

extension ARM.AProfile.Timestamp.Read: Swift.Equatable {}
extension ARM.AProfile.Timestamp.Read: Swift.Hashable {}
