extension ISO.`8824`.`1`.Error {

    public struct Code: Hashable, Sendable, CustomStringConvertible {
        @usableFromInline
        var backingCode: Backing

        @usableFromInline
        init(_ backingCode: Backing) {
            self.backingCode = backingCode
        }
    }
}

extension ISO.`8824`.`1`.Error.Code {

    public static let unexpectedFieldType = ISO.`8824`.`1`.Error.Code(.unexpectedFieldType)

    public static let invalidASN1Object = ISO.`8824`.`1`.Error.Code(.invalidASN1Object)

    public static let invalidASN1IntegerEncoding = ISO.`8824`.`1`.Error.Code(.invalidASN1IntegerEncoding)

    public static let truncatedASN1Field = ISO.`8824`.`1`.Error.Code(.truncatedASN1Field)

    public static let unsupportedFieldLength = ISO.`8824`.`1`.Error.Code(.unsupportedFieldLength)

    public static let invalidStringRepresentation = ISO.`8824`.`1`.Error.Code(
        .invalidStringRepresentation
    )

    public static let tooFewOIDComponents = ISO.`8824`.`1`.Error.Code(.tooFewOIDComponents)

    public var description: String {
        switch self.backingCode {
        case .unexpectedFieldType: "unexpectedFieldType"
        case .invalidASN1Object: "invalidASN1Object"
        case .invalidASN1IntegerEncoding: "invalidASN1IntegerEncoding"
        case .truncatedASN1Field: "truncatedASN1Field"
        case .unsupportedFieldLength: "unsupportedFieldLength"
        case .invalidStringRepresentation: "invalidStringRepresentation"
        case .tooFewOIDComponents: "tooFewOIDComponents"
        }
    }
}
