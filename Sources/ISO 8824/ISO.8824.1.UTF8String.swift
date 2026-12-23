extension ISO.`8824`.`1` {

    public struct UTF8String {

        public var bytes: ArraySlice<UInt8> {
            didSet {
                precondition(Self._isValid(self.bytes))
            }
        }

        @inlinable
        public init(contentBytes: ArraySlice<UInt8>) throws(ISO.`8824`.`1`.Error) {
            self.bytes = contentBytes
            guard Self._isValid(self.bytes) else {
                throw ISO.`8824`.`1`.Error.invalidStringRepresentation(
                    reason: "Invalid bytes for UTF8String"
                )
            }
        }
    }
}

extension ISO.`8824`.`1`.UTF8String {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .utf8String
    }

    @inlinable
    public init(_ string: String) {
        self.bytes = ArraySlice(string.utf8)
    }

    @inlinable
    package static func _isValid(_ bytes: ArraySlice<UInt8>) -> Bool {
        String(validating: bytes, as: UTF8.self) != nil
    }
}

extension ISO.`8824`.`1`.UTF8String: Hashable {}

extension ISO.`8824`.`1`.UTF8String: Sendable {}

#if !hasFeature(Embedded)
    extension ISO.`8824`.`1`.UTF8String: ExpressibleByStringLiteral {
        @inlinable
        public init(stringLiteral value: StringLiteralType) {
            self.init(value)
        }
    }
#endif
