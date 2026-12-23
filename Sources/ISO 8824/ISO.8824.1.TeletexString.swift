extension ISO.`8824`.`1` {

    public struct TeletexString {

        public var bytes: ArraySlice<UInt8>

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) {
            self.bytes = contentBytes
        }
    }
}

extension ISO.`8824`.`1`.TeletexString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .teletexString
    }
}

extension ISO.`8824`.`1`.TeletexString: Hashable {}

extension ISO.`8824`.`1`.TeletexString: Sendable {}
