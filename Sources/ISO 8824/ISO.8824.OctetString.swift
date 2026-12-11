extension ISO.`8824` {

    public struct OctetString {

        public var bytes: ArraySlice<UInt8>

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) {
            self.bytes = contentBytes
        }
    }
}

extension ISO.`8824`.OctetString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .octetString
    }
}

extension ISO.`8824`.OctetString: Hashable {}

extension ISO.`8824`.OctetString: Sendable {}

extension ISO.`8824`.OctetString {}
