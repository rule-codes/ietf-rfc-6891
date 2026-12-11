extension IETF.RFC.`6891` {
    @frozen public struct Version: RawRepresentable, Sendable, Hashable, Codable, Comparable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6891`.Version {
    public static let zero = Self(__unchecked: (), rawValue: 0)

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`6891`.Version {
    var byte: Byte { Byte(rawValue) }
}
