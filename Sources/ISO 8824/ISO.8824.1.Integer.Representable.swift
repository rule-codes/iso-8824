extension ISO.`8824`.`1`.Integer {

    public protocol Representable {
        static var isSigned: Bool { get }

        func withBigEndianIntegerBytes<ReturnType, E: Swift::Error>(
            _ body: (Span<UInt8>) throws(E) -> ReturnType
        ) throws(E) -> ReturnType
    }
}

extension ISO.`8824`.`1`.Integer.Representable where Self: FixedWidthInteger {
    @inlinable
    @_disfavoredOverload
    public func withBigEndianIntegerBytes<ReturnType, E: Swift::Error>(
        _ body: (Span<UInt8>) throws(E) -> ReturnType
    ) throws(E) -> ReturnType {
        let bytes = ISO.`8824`.`1`.Integer.Bytes(self)
        return try withTemporaryAllocation(of: UInt8.self, capacity: bytes.count) { output throws(E) in
            for byte in bytes {
                output.append(byte)
            }
            return try body(output.span)
        }
    }
}

extension Int8: ISO.`8824`.`1`.Integer.Representable {}

extension UInt8: ISO.`8824`.`1`.Integer.Representable {}

extension Int16: ISO.`8824`.`1`.Integer.Representable {}

extension UInt16: ISO.`8824`.`1`.Integer.Representable {}

extension Int32: ISO.`8824`.`1`.Integer.Representable {}

extension UInt32: ISO.`8824`.`1`.Integer.Representable {}

extension Int64: ISO.`8824`.`1`.Integer.Representable {}

extension UInt64: ISO.`8824`.`1`.Integer.Representable {}

extension Int: ISO.`8824`.`1`.Integer.Representable {}

extension UInt: ISO.`8824`.`1`.Integer.Representable {}

extension ArraySlice: ISO.`8824`.`1`.Integer.Representable where Element == UInt8 {
    @inlinable
    @_disfavoredOverload
    public static var isSigned: Bool {
        return false
    }

    @inlinable
    @_disfavoredOverload
    public func withBigEndianIntegerBytes<ReturnType, E: Swift::Error>(
        _ body: (Span<UInt8>) throws(E) -> ReturnType
    ) throws(E) -> ReturnType {
        return try body(self.span)
    }
}
