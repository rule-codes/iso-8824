extension ISO.`8824`.`1` {

    public struct Identifier {

        public var tagNumber: UInt

        public var tagClass: Class

        @inlinable
        public init(tagWithNumber number: UInt, tagClass: Class) {
            self.tagNumber = number
            self.tagClass = tagClass
        }
    }
}

extension ISO.`8824`.`1`.Identifier {

    // swift-format-ignore: DontRepeatTypeInStaticProperties
    public static let objectIdentifier = ISO.`8824`.`1`.Identifier(tagWithNumber: 6, tagClass: .universal)

    public static let bitString = ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .universal)

    public static let octetString = ISO.`8824`.`1`.Identifier(tagWithNumber: 4, tagClass: .universal)

    public static let integer = ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .universal)

    public static let sequence = ISO.`8824`.`1`.Identifier(tagWithNumber: 16, tagClass: .universal)

    public static let set = ISO.`8824`.`1`.Identifier(tagWithNumber: 17, tagClass: .universal)

    public static let null = ISO.`8824`.`1`.Identifier(tagWithNumber: 5, tagClass: .universal)

    public static let boolean = ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .universal)

    public static let enumerated = ISO.`8824`.`1`.Identifier(tagWithNumber: 10, tagClass: .universal)

    public static let utf8String = ISO.`8824`.`1`.Identifier(tagWithNumber: 12, tagClass: .universal)

    public static let numericString = ISO.`8824`.`1`.Identifier(tagWithNumber: 18, tagClass: .universal)

    public static let printableString = ISO.`8824`.`1`.Identifier(tagWithNumber: 19, tagClass: .universal)

    public static let teletexString = ISO.`8824`.`1`.Identifier(tagWithNumber: 20, tagClass: .universal)

    public static let videotexString = ISO.`8824`.`1`.Identifier(tagWithNumber: 21, tagClass: .universal)

    public static let ia5String = ISO.`8824`.`1`.Identifier(tagWithNumber: 22, tagClass: .universal)

    public static let graphicString = ISO.`8824`.`1`.Identifier(tagWithNumber: 25, tagClass: .universal)

    public static let visibleString = ISO.`8824`.`1`.Identifier(tagWithNumber: 26, tagClass: .universal)

    public static let generalString = ISO.`8824`.`1`.Identifier(tagWithNumber: 27, tagClass: .universal)

    public static let universalString = ISO.`8824`.`1`.Identifier(tagWithNumber: 28, tagClass: .universal)

    public static let bmpString = ISO.`8824`.`1`.Identifier(tagWithNumber: 30, tagClass: .universal)

    public static let generalizedTime = ISO.`8824`.`1`.Identifier(tagWithNumber: 24, tagClass: .universal)

    public static let utcTime = ISO.`8824`.`1`.Identifier(tagWithNumber: 23, tagClass: .universal)
}

extension ISO.`8824`.`1`.Identifier: Hashable {}

extension ISO.`8824`.`1`.Identifier: Sendable {}

extension ISO.`8824`.`1`.Identifier: CustomStringConvertible {
    @inlinable
    public var description: String {
        var text = ""
        text.reserveCapacity(64)
        self.write(to: &text)
        return text
    }

    @usableFromInline
    func write(to text: inout String) {
        let tagClass: String
        switch self.tagClass {
        case .universal: tagClass = "universal"
        case .application: tagClass = "application"
        case .contextSpecific: tagClass = "contextSpecific"
        case .private: tagClass = "private"
        }
        text += "ISO.8824.Identifier(tagNumber: "
        text += String(self.tagNumber)
        text += ", tagClass: "
        text += tagClass
        text += ")"
    }
}
