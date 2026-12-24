import ISO_8824
import Testing

private enum Refusal: Swift::Error {
    case thrown
}

extension Int {
    fileprivate typealias IntegerBytes = String
}

extension ArraySlice<UInt8> {
    fileprivate typealias IntegerBytes = String
}

extension FixedWidthInteger {
    fileprivate var neededBytes: String { "mine" }
}

@Suite
struct `ISO.8824.1.Integer.Representable Tests` {
    static func bytes(of value: some ISO.`8824`.`1`.Integer.Representable) -> [UInt8] {
        value.withBigEndianIntegerBytes { bytes in bytes.indices.map { bytes[$0] } }
    }

    @Test
    func `a slice of bytes is an unsigned integer that gives its bytes unchanged`() {
        let slice: ArraySlice<UInt8> = [0x00, 0x80, 0x01]
        #expect(ArraySlice<UInt8>.isSigned == false)
        #expect(Self.bytes(of: slice) == [0x00, 0x80, 0x01])
    }

    @Test
    func `a number gives its bytes, the highest first, and none for zero`() {
        #expect(Self.bytes(of: 0) == [])
        #expect(Self.bytes(of: 0x01_0203) == [1, 2, 3])
        #expect(Self.bytes(of: UInt64.max) == Array(repeating: 0xFF, count: 8))
        #expect(Self.bytes(of: Int16.min) == [0x80, 0])
    }

    @Test
    func `an error of the body reaches the caller with its type`() {
        #expect(throws: Refusal.thrown) {
            try 5.withBigEndianIntegerBytes { _ throws(Refusal) in throw .thrown }
        }
    }

    @Test
    func `the names IntegerBytes and neededBytes stay free for a user`() {
        #expect(Int.IntegerBytes.self == String.self)
        #expect(ArraySlice<UInt8>.IntegerBytes.self == String.self)
        #expect(5.neededBytes == "mine")
    }
}
