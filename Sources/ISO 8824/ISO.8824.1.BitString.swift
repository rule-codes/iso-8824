extension ISO.`8824`.`1` {

    public struct BitString {

        @usableFromInline var _bytes: ArraySlice<UInt8>
        @usableFromInline var _paddingBits: Cardinal

        @inlinable
        public init(bytes: ArraySlice<UInt8>, paddingBits: Cardinal = 0) throws(ISO.`8824`.`1`.Error) {
            self._bytes = bytes
            self._paddingBits = paddingBits
            try self._validate()
        }
    }
}

extension ISO.`8824`.`1`.BitString {

    @inlinable
    public var bytes: ArraySlice<UInt8> {
        self._bytes
    }

    @inlinable
    public var paddingBits: Cardinal {
        self._paddingBits
    }
}

extension ISO.`8824`.`1`.BitString {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .bitString
    }

    @inlinable
    package func _validate() throws(ISO.`8824`.`1`.Error) {
        guard self.paddingBits < 8 else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "Invalid number of padding bits for BitString: \(self.paddingBits)"
            )
        }

        guard let finalByte = self.bytes.last else {
            if self.paddingBits != 0 {

                throw ISO.`8824`.`1`.Error.invalidASN1Object(
                    reason: "Invalid number of padding bits for BitString: \(self.paddingBits)"
                )
            }

            return
        }

        let mask = ~(UInt8.max << Int(clamping: self.paddingBits))
        if (finalByte & mask) != 0 {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason:
                    "Invalid padding bits in BitString: \(self.paddingBits) of padding, \(finalByte) final byte"
            )
        }
    }
}

extension ISO.`8824`.`1`.BitString: Hashable {}

extension ISO.`8824`.`1`.BitString: Sendable {}
