extension ISO.`8824` {

    public struct UniversalString {

        public var bytes: ArraySlice<UInt8>

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) {
            self.bytes = contentBytes
        }
    }
}

extension ISO.`8824`.UniversalString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .universalString
    }
}

extension ISO.`8824`.UniversalString: Hashable {}

extension ISO.`8824`.UniversalString: Sendable {}

#if !hasFeature(Embedded)
    extension ISO.`8824`.UniversalString: ExpressibleByStringLiteral {
        @inlinable
        public init(stringLiteral value: StringLiteralType) {
            var content: [UInt8] = []
            _ = transcode(
                value.utf8.makeIterator(),
                from: UTF8.self,
                to: UTF32.self,
                stoppingOnError: false
            ) { scalar in
                content.append(UInt8(truncatingIfNeeded: scalar >> 24))
                content.append(UInt8(truncatingIfNeeded: scalar >> 16))
                content.append(UInt8(truncatingIfNeeded: scalar >> 8))
                content.append(UInt8(truncatingIfNeeded: scalar))
            }
            self.init(contentBytes: ArraySlice(content))
        }
    }
#endif
