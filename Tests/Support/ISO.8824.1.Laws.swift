public import ISO_8824

extension ISO.`8824`.`1` {
    public enum Laws {}
}

extension ISO.`8824`.`1`.Laws {
    @inlinable
    public static func bigEndianBytes<I: ISO.`8824`.`1`.Integer.Representable & FixedWidthInteger>(
        rebuild value: I
    ) -> Bool {
        let rebuilt = value.withBigEndianIntegerBytes { bytes in
            bytes.indices.reduce(I.zero) { ($0 << 8) | I(truncatingIfNeeded: bytes[$1]) }
        }
        return rebuilt == value
    }
}

extension ISO.`8824` {
    public typealias Laws = ISO.`8824`.`1`.Laws
}
