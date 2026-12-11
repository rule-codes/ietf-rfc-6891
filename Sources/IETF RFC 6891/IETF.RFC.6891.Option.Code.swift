import Binary

extension IETF.RFC.`6891`.Option {
    @frozen public struct Code: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6891`.Option.Code {
    var bytes: [Byte] { rawValue.bytes(endianness: .big) }
}
