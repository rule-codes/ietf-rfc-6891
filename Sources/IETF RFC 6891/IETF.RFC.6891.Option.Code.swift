import Binary

extension IETF.RFC.`6891`.Option {
    /// EDNS Option Code
    ///
    /// Option codes are assigned by IANA.
    public struct Code: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        /// Creates an Option Code WITHOUT validation
        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`6891`.Option.Code {
    /// The option code as its two bytes in network order
    var bytes: [Byte] { rawValue.bytes(endianness: .big) }
}
