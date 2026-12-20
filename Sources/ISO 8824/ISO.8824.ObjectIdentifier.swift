extension ISO.`8824` {

    public struct ObjectIdentifier {

        public private(set) var bytes: ArraySlice<UInt8>

        @usableFromInline
        init(_bytes bytes: ArraySlice<UInt8>) {
            self.bytes = bytes
        }

        public init(encodedForm bytes: ArraySlice<UInt8>) throws(ISO.`8824`.Error) {
            try Self.validateObjectIdentifierInEncodedForm(bytes)
            self.bytes = bytes
        }
    }
}

extension ISO.`8824`.ObjectIdentifier {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .objectIdentifier
    }

    @inlinable
    public static func validateObjectIdentifierInEncodedForm(
        _ content: ArraySlice<UInt8>
    ) throws(ISO.`8824`.Error) {
        var content = content

        guard content.count >= 1 else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Zero components in OID")
        }

        while content.count > 0 {
            _ = try content.readUIntUsing8BitBytesASN1Discipline()
        }
    }

    @inlinable
    public var oidComponents: [UInt] {
        var components = [UInt]()
        components.reserveCapacity(bytes.count + 1)
        self._forEachComponent { components.append($0) }
        return components
    }

    @inlinable
    package func _forEachComponent(_ body: (UInt) -> Void) {
        var content = bytes

        var isFirst = true
        while content.count > 0 {
            let subcomponent: UInt
            do throws(ISO.`8824`.Error) {
                subcomponent = try content.readUIntUsing8BitBytesASN1Discipline()
            } catch {
                preconditionFailure(
                    """
                    Error while trying to read UInt using 8 bit ASN.1 Discipline: \(error). \
                    ISO.`8824`.ObjectIdentifier validates the encoded format during initialisation and this should be impossible.
                    """
                )
            }
            if isFirst {
                isFirst = false
                let (first, second) =
                    subcomponent < 80
                    ? subcomponent.quotientAndRemainder(dividingBy: 40)
                    : (2, subcomponent - 80)
                body(first)
                body(second)
            } else {
                body(subcomponent)
            }
        }
        precondition(
            !isFirst,
            "Zero components in OID. ISO.8824.ObjectIdentifier validates the encoded format during initialisation and this should be impossible."
        )
    }

    @inlinable
    package static func _writeOIDSubidentifier(_ identifier: UInt, into array: inout [UInt8]) {
        array.writeUsing7BitBytesASN1Discipline(unsignedInteger: identifier)
    }
}

extension ISO.`8824`.ObjectIdentifier: Hashable {}

extension ISO.`8824`.ObjectIdentifier: Sendable {}

extension ISO.`8824`.ObjectIdentifier {

    @inlinable
    public init(elements: some Swift::Collection<UInt>) throws(ISO.`8824`.Error) {
        var iterator = elements.makeIterator()
        try self.init(_components: &iterator, capacity: 2 * elements.count)
    }

    @inlinable
    init(
        _components iterator: inout some IteratorProtocol<UInt>,
        capacity: Int
    ) throws(ISO.`8824`.Error) {
        var bytes = [UInt8]()

        guard let firstComponent = iterator.next(), let secondComponent = iterator.next() else {
            throw ISO.`8824`.Error.tooFewOIDComponents(
                reason: "Invalid number of OID components: must be at least two!"
            )
        }

        guard firstComponent <= 2, firstComponent == 2 || secondComponent < 40 else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid leading OID arcs: \(firstComponent).\(secondComponent)"
            )
        }

        let (serializedFirstComponent, overflow) = (firstComponent * 40)
            .addingReportingOverflow(secondComponent)
        guard !overflow else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Unable to store OID subidentifier")
        }
        bytes.reserveCapacity(capacity)
        ISO.`8824`.ObjectIdentifier._writeOIDSubidentifier(serializedFirstComponent, into: &bytes)

        while let component = iterator.next() {
            ISO.`8824`.ObjectIdentifier._writeOIDSubidentifier(component, into: &bytes)
        }
        self.init(_bytes: bytes[...])
    }
}

#if !hasFeature(Embedded)
    extension ISO.`8824`.ObjectIdentifier: ExpressibleByStringLiteral {
        @inlinable
        public init(stringLiteral dotRepresentation: String) {

            do throws(ISO.`8824`.Error) {
                try self.init(dotRepresentation: dotRepresentation)
            } catch {
                preconditionFailure("ObjectIdentifier literal must be valid: \(error)")
            }
        }

        @inlinable
        public init(dotRepresentation: Substring) throws(ISO.`8824`.Error) {
            var validation = Dotted(dotRepresentation.utf8)
            while validation.next() != nil {}
            guard !validation.invalid else {
                throw ISO.`8824`.Error.invalidStringRepresentation(reason: "Invalid octet in OID")
            }
            var components = Dotted(dotRepresentation.utf8)
            try self.init(_components: &components, capacity: dotRepresentation.utf8.count)
        }

        @inlinable
        public init(dotRepresentation: String) throws(ISO.`8824`.Error) {
            try self.init(dotRepresentation: Substring(dotRepresentation))
        }
    }
#endif

extension ISO.`8824`.ObjectIdentifier: ExpressibleByArrayLiteral {
    @inlinable
    public init(arrayLiteral elements: UInt...) {

        do throws(ISO.`8824`.Error) {
            try self.init(elements: elements)
        } catch {
            preconditionFailure("ObjectIdentifier literal must be valid: \(error)")
        }
    }
}

extension ISO.`8824`.ObjectIdentifier: CustomStringConvertible {
    @inlinable
    public var description: String {
        var result = ""
        result.reserveCapacity(bytes.count * 4)
        var isFirst = true
        self._forEachComponent { component in
            if !isFirst { result.append(".") }
            isFirst = false
            result.append(String(component))
        }
        return result
    }
}

extension ArraySlice where Element == UInt8 {

    @inlinable
    public mutating func readUIntUsing8BitBytesASN1Discipline() throws(ISO.`8824`.Error) -> UInt {

        guard let subidentifierEndIndex = self.firstIndex(where: { $0 & 0x80 == 0x00 }) else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Invalid encoding for OID subidentifier")
        }

        let oidSlice = self[self.startIndex...subidentifierEndIndex]

        guard let firstByte = oidSlice.first, firstByte != 0x80 else {

            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "OID subidentifier encoded with leading 0 byte"
            )
        }

        self = self[self.index(after: subidentifierEndIndex)...]

        return try UInt(sevenBitBigEndianBytes: oidSlice)
    }
}

extension UInt {

    @inlinable
    public init<Bytes: Swift::Collection>(sevenBitBigEndianBytes bytes: Bytes) throws(ISO.`8824`.Error)
    where Bytes.Element == UInt8 {

        guard ((bytes.count * 7) + 7) / 8 <= MemoryLayout<UInt>.size else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Unable to store OID subidentifier")
        }

        self = 0

        var shift = (bytes.count &* 7) &- 7

        var index = bytes.startIndex
        while shift >= 0 {
            self |= UInt(bytes[index] & 0x7F) << shift
            bytes.formIndex(after: &index)
            shift &-= 7
        }
    }
}

extension Array where Element == UInt8 {

    @inlinable
    public mutating func writeUsing7BitBytesASN1Discipline(unsignedInteger identifier: UInt) {

        let bitsToWrite = UInt.bitWidth - identifier.leadingZeroBitCount
        let bytesToWrite = (bitsToWrite + 6) / 7

        guard bytesToWrite > 0 else {

            self.append(0)
            return
        }

        for byteNumber in (1..<bytesToWrite).reversed() {
            let shift = byteNumber * 7
            let byte = UInt8((identifier >> shift) & 0x7f) | 0x80
            self.append(byte)
        }

        let byte = UInt8((identifier & 0x7F))
        self.append(byte)
    }
}
