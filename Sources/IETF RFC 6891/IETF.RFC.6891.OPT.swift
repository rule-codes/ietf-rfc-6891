public import Binary

extension IETF.RFC.`6891` {
    @frozen public struct OPT: Sendable, Hashable {
        public let udpPayloadSize: UInt16

        public let extendedRcode: ExtendedRcode

        public let version: Version

        public let dnssecOK: Bool

        public let options: [Option]

        init(
            __unchecked _: Void,
            udpPayloadSize: UInt16,
            extendedRcode: ExtendedRcode,
            version: Version,
            dnssecOK: Bool,
            options: [Option]
        ) {
            self.udpPayloadSize = udpPayloadSize
            self.extendedRcode = extendedRcode
            self.version = version
            self.dnssecOK = dnssecOK
            self.options = options
        }
    }
}

extension IETF.RFC.`6891`.OPT {
    public init(
        udpPayloadSize: UInt16 = 4096,
        extendedRcode: IETF.RFC.`6891`.ExtendedRcode = .zero,
        version: IETF.RFC.`6891`.Version = .zero,
        dnssecOK: Bool = false,
        options: [IETF.RFC.`6891`.Option] = []
    ) throws(Error) {
        let length = options.reduce(0) { $0 + 4 + $1.data.count }
        guard length <= Self.maximumOptionsLength else {
            throw .optionsTooLong(length)
        }
        self.udpPayloadSize = udpPayloadSize
        self.extendedRcode = extendedRcode
        self.version = version
        self.dnssecOK = dnssecOK
        self.options = options
    }
}

extension IETF.RFC.`6891`.OPT {
    public static let minimumUDPPayloadSize: UInt16 = 512

    public static let defaultUDPPayloadSize: UInt16 = 4096

    public static let maximumUDPPayloadSize: UInt16 = 65535

    public static let maximumOptionsLength = Int(UInt16.max)
}

extension IETF.RFC.`6891`.OPT: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ opt: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(Byte(0))

        buffer.append(Byte(0))
        buffer.append(Byte(41))

        buffer.append(contentsOf: opt.udpPayloadSize.bytes(endianness: .big))

        buffer.append(opt.extendedRcode.byte)
        buffer.append(opt.version.byte)

        var flags: UInt16 = 0
        if opt.dnssecOK {
            flags |= 0x8000
        }
        buffer.append(contentsOf: flags.bytes(endianness: .big))

        var optionData: [Byte] = []
        for option in opt.options {
            IETF.RFC.`6891`.Option.serialize(option, into: &optionData)
        }

        buffer.append(contentsOf: UInt16(optionData.count).bytes(endianness: .big))

        buffer.append(contentsOf: optionData)
    }
}

extension IETF.RFC.`6891`.OPT {
    public static var `default`: Self {
        Self(
            __unchecked: (),
            udpPayloadSize: defaultUDPPayloadSize,
            extendedRcode: .zero,
            version: .zero,
            dnssecOK: false,
            options: []
        )
    }

    public static var dnssec: Self {
        Self(
            __unchecked: (),
            udpPayloadSize: defaultUDPPayloadSize,
            extendedRcode: .zero,
            version: .zero,
            dnssecOK: true,
            options: []
        )
    }
}
