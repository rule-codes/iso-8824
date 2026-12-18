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

            self.init(
                contentBytes: ArraySlice(
                    value.utf16.flatMap { codeUnit in
                        [UInt8(truncatingIfNeeded: codeUnit >> 8), UInt8(truncatingIfNeeded: codeUnit)]
                    }
                )
            )
        }
    }
#endif
