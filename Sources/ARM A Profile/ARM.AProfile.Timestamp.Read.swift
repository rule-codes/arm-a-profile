#if os(none) && (arch(arm64) || arch(arm))
    public import ARM_Shims
#endif

extension ARM.AProfile.Timestamp {

    public struct Read: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension ARM.AProfile.Timestamp.Read {

    @inline(always)
    public func physical() -> CPU.Timestamp? {
        #if os(none) && (arch(arm64) || arch(arm))
            .init(swift_arm_timestamp_physical_v1())
        #else
            nil
        #endif
    }
}

extension ARM.AProfile.Timestamp.Read: Swift.Equatable {}
extension ARM.AProfile.Timestamp.Read: Swift.Hashable {}
