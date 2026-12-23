extension ISO.`8824`.`1` {

    public struct UniversalString {

        public var bytes: ArraySlice<UInt8>

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) {
            self.bytes = contentBytes
        }
    }
}

extension ISO.`8824`.`1`.UniversalString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .universalString
    }
}

extension ISO.`8824`.`1`.UniversalString: Hashable {}

extension ISO.`8824`.`1`.UniversalString: Sendable {}

#if !hasFeature(Embedded)
    extension ISO.`8824`.`1`.UniversalString: ExpressibleByStringLiteral {
        @inlinable
        public init(stringLiteral value: StringLiteralType) {
            var content = ArraySlice<UInt8>()
            content.reserveCapacity(4 * value.unicodeScalars.count)
            for scalar in value.unicodeScalars {
                let code = scalar.value
                content.append(UInt8(truncatingIfNeeded: code >> 24))
                content.append(UInt8(truncatingIfNeeded: code >> 16))
                content.append(UInt8(truncatingIfNeeded: code >> 8))
                content.append(UInt8(truncatingIfNeeded: code))
            }
            self.init(contentBytes: content)
        }
    }
#endif
