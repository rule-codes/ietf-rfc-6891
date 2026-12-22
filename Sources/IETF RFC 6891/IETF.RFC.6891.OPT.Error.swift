extension IETF.RFC.`6891`.OPT {

    @frozen public enum Error: Swift::Error, Equatable {

        case optionsTooLong(_ length: Int)
    }
}

extension IETF.RFC.`6891`.OPT.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .optionsTooLong(let length):
            var text = ""
            text.reserveCapacity(64)
            text.append("OPT RDATA is too long (")
            text.append(String(length))
            text.append(" bytes, maximum 65535)")
            return text
        }
    }
}

extension IETF.RFC.`6891`.OPT.Error: Swift.Hashable {}
