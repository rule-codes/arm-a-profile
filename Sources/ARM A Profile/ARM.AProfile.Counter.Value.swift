public import Binary

extension ARM.AProfile.Counter {

    public struct Value: Hashable, RawRepresentable, ExpressibleByIntegerLiteral {
        public var rawValue: UInt64

        @inlinable
        public init(rawValue: UInt64) {
            self.rawValue = rawValue
        }

        @inlinable
        public init(_ rawValue: UInt64) {
            self.rawValue = rawValue
        }

        @inlinable
        public init(integerLiteral value: UInt64) {
            self.rawValue = value
        }
    }
}

extension ARM.AProfile.Counter.Value: Binary.Serializable {}
