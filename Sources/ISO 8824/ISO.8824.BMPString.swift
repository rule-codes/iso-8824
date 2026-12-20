extension ISO.`8824` {

    public struct BMPString {

        public var bytes: ArraySlice<UInt8>

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) {
            self.bytes = contentBytes
        }
    }
}

extension ISO.`8824`.BMPString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .bmpString
    }
}

extension ISO.`8824`.BMPString: Hashable {}

extension ISO.`8824`.BMPString: Sendable {}

#if !hasFeature(Embedded)
    extension ISO.`8824`.BMPString: ExpressibleByStringLiteral {
        @inlinable
        public init(stringLiteral value: StringLiteralType) {
            guard
                value.utf16.allSatisfy({ codeUnit in
                    !(0xD800...0xDFFF).contains(codeUnit)
                })
            else {
                preconditionFailure(
                    "BMPString cannot contain characters outside the Basic Multilingual Plane: '\(value)'"
                )
            }

            var content = ArraySlice<UInt8>()
            content.reserveCapacity(2 * value.utf16.count)
            for codeUnit in value.utf16 {
                content.append(UInt8(truncatingIfNeeded: codeUnit >> 8))
                content.append(UInt8(truncatingIfNeeded: codeUnit))
            }
            self.init(contentBytes: content)
        }
    }
#endif
