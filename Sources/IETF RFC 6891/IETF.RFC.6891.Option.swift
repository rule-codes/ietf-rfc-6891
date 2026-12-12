public import Binary

extension IETF.RFC.`6891` {
    @frozen public struct Option: Sendable, Hashable {
        public let code: Code

        public let data: [Byte]

        init(__unchecked _: Void, code: Code, data: [Byte]) {
            self.code = code
            self.data = data
        }
    }
}

extension IETF.RFC.`6891`.Option {
    public init(code: Code, data: [Byte]) throws(Error) {
        guard data.count <= Self.maximumDataLength else {
            throw .dataTooLong(data.count)
        }
        self.init(__unchecked: (), code: code, data: data)
    }

    @_disfavoredOverload
    public init(code: Code, data: [UInt8]) throws(Error) {
        guard data.count <= Self.maximumDataLength else {
            throw .dataTooLong(data.count)
        }
        self.init(__unchecked: (), code: code, data: data.map(Byte.init(bitPattern:)))
    }
}

extension IETF.RFC.`6891`.Option {
    public static let maximumDataLength = Int(UInt16.max)
}

extension IETF.RFC.`6891`.Option: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ option: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        IETF.RFC.`6891`.Option.Code.serialize(option.code, into: &buffer)
        buffer.append(UInt16(option.data.count), endianness: .big)
        buffer.append(contentsOf: option.data)
    }
}

extension IETF.RFC.`6891`.Option.Code {

    public static let llq = Self(__unchecked: (), rawValue: 1)

    public static let updateLease = Self(__unchecked: (), rawValue: 2)

    public static let nsid = Self(__unchecked: (), rawValue: 3)

    public static let dau = Self(__unchecked: (), rawValue: 5)

    public static let dhu = Self(__unchecked: (), rawValue: 6)

    public static let n3u = Self(__unchecked: (), rawValue: 7)

    public static let clientSubnet = Self(__unchecked: (), rawValue: 8)

    public static let expire = Self(__unchecked: (), rawValue: 9)

    public static let cookie = Self(__unchecked: (), rawValue: 10)

    public static let tcpKeepalive = Self(__unchecked: (), rawValue: 11)

    public static let padding = Self(__unchecked: (), rawValue: 12)

    public static let chain = Self(__unchecked: (), rawValue: 13)

    public static let keyTag = Self(__unchecked: (), rawValue: 14)

    public static let extendedError = Self(__unchecked: (), rawValue: 15)
}
