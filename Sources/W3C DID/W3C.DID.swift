extension W3C {

    public struct DID: Sendable, Hashable {

        public let method: String

        public let identifier: String

        public init(_ text: some StringProtocol) throws(W3C.DID.Error) {
            var parts = String(text).utf8.split(separator: UInt8(ascii: ":"), maxSplits: 2, omittingEmptySubsequences: false)[...]
            guard parts.count == 3, parts.popFirst()?.elementsEqual("did".utf8) == true else { throw .scheme }
            guard let method = parts.popFirst(), !method.isEmpty, method.allSatisfy(Self.isMethod) else { throw .method }
            guard let identifier = parts.popFirst(), Self.isIdentifier(identifier) else { throw .identifier }
            self.method = String(decoding: method, as: UTF8.self)
            self.identifier = String(decoding: identifier, as: UTF8.self)
        }
    }
}

extension W3C.DID {

    private static func isMethod(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "0")...UInt8(ascii: "9"): true
        default: false
        }
    }

    private static func isHexadecimal(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: "0")...UInt8(ascii: "9"), UInt8(ascii: "a")...UInt8(ascii: "f"), UInt8(ascii: "A")...UInt8(ascii: "F"):
            true

        default: false
        }
    }

    private static func isIdentifier(_ bytes: some Swift.Collection<UInt8>) -> Bool {
        var escaped = 0
        var last: UInt8?
        for byte in bytes {
            if escaped > 0 {
                guard isHexadecimal(byte) else { return false }
                escaped -= 1
            } else {
                switch byte {
                case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "A")...UInt8(ascii: "Z"),
                    UInt8(ascii: "0")...UInt8(ascii: "9"), UInt8(ascii: "."), UInt8(ascii: "-"), UInt8(ascii: "_"),
                    UInt8(ascii: ":"):
                    break

                case UInt8(ascii: "%"): escaped = 2
                default: return false
                }
            }
            last = byte
        }
        return escaped == 0 && last != nil && last != UInt8(ascii: ":")
    }
}

extension W3C.DID: CustomStringConvertible {

    public var description: String { "did:\(method):\(identifier)" }
}
