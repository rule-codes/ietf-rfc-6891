extension IETF.RFC.`6891` {
    @frozen public enum Rcode {
    }
}

extension IETF.RFC.`6891`.Rcode {
    public static let noError: UInt16 = 0

    public static let formatError: UInt16 = 1

    public static let serverFailure: UInt16 = 2

    public static let nxDomain: UInt16 = 3

    public static let notImplemented: UInt16 = 4

    public static let refused: UInt16 = 5

    public static let badVersion: UInt16 = 16

    public static let badSignature: UInt16 = 16

    public static let badKey: UInt16 = 17

    public static let badTime: UInt16 = 18

    public static let badMode: UInt16 = 19

    public static let badName: UInt16 = 20

    public static let badAlgorithm: UInt16 = 21

    public static let badTruncation: UInt16 = 22

    public static let badCookie: UInt16 = 23
}
