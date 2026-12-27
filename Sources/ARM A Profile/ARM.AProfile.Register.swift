public import ARM_Shims

extension ARM.AProfile {

    public enum Register {}
}

extension ARM.AProfile.Register {

    @inline(always)
    public static func frequency() -> ARM.AProfile.Counter.Frequency {
        .init(swift_arm_register_read_v1(System.frequency.rawValue))
    }

    @inline(always)
    public static func physical() -> ARM.AProfile.Counter.Value? {
        #if os(none) && (arch(arm64) || arch(arm))
            .init(swift_arm_register_read_v1(System.physical.rawValue))
        #else
            nil
        #endif
    }

    @inline(always)
    public static func virtual() -> ARM.AProfile.Counter.Value {
        .init(swift_arm_register_read_v1(System.virtual.rawValue))
    }
}
