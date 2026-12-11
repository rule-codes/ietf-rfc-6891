extension IETF.RFC.`6891` {
    @frozen public struct ExtendedRcode: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt8

        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6891`.ExtendedRcode {
    public static let zero = Self(__unchecked: (), rawValue: 0)

    public func fullRcode(headerRcode: UInt8) -> UInt16 {
        (UInt16(rawValue) << 4) | UInt16(headerRcode & 0x0F)
    }
}

extension IETF.RFC.`6891` {
}

extension IETF.RFC.`6891`.ExtendedRcode {
    var byte: Byte { Byte(rawValue) }
}
