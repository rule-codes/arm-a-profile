public import ARM_Shims

extension ARM.A.Profile {

    public enum Register {}
}

extension ARM.A.Profile.Register {

    @inline(always)
    public static func frequency() -> ARM.A.Profile.Counter.Frequency {
        .init(swift_arm_register_read_v1(System.frequency.rawValue))
    }

    @inline(always)
    public static func physical() -> ARM.A.Profile.Counter.Value {
        .init(swift_arm_register_read_v1(System.physical.rawValue))
    }

    @inline(always)
    public static func virtual() -> ARM.A.Profile.Counter.Value {
        .init(swift_arm_register_read_v1(System.virtual.rawValue))
    }
}
