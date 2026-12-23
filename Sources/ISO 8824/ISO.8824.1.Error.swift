extension ISO.`8824`.`1` {

    public struct Error: Swift::Error, Hashable, CustomStringConvertible {
        public let code: Code

        @usableFromInline
        let reason: String

        @usableFromInline
        let fileID: String

        @usableFromInline
        let line: UInt

        @usableFromInline
        let identifier: ISO.`8824`.`1`.Identifier?

        @usableFromInline
        init(
            code: Code,
            reason: String,
            fileID: String,
            line: UInt,
            identifier: ISO.`8824`.`1`.Identifier? = nil
        ) {
            self.code = code
            self.reason = reason
            self.fileID = fileID
            self.line = line
            self.identifier = identifier
        }
    }
}

extension ISO.`8824`.`1`.Error {

    public static func == (lhs: ISO.`8824`.`1`.Error, rhs: ISO.`8824`.`1`.Error) -> Bool {
        lhs.code == rhs.code
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.code)
    }

    public var description: String {
        var text = "ISO.8824.Error."
        text.reserveCapacity(128 + self.reason.utf8.count + self.fileID.utf8.count)
        text += self.code.description
        text += ": "
        if let identifier = self.identifier {
            identifier.write(to: &text)
        } else {
            text += self.reason
        }
        text += " "
        text += self.fileID
        text += ":"
        text += String(self.line)
        return text
    }

    @inline(never)
    public static func unexpectedFieldType(
        _ identifier: ISO.`8824`.`1`.Identifier,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .unexpectedFieldType,
            reason: "",
            fileID: file,
            line: line,
            identifier: identifier
        )
    }

    @inline(never)
    public static func invalidASN1Object(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .invalidASN1Object,
            reason: reason,
            fileID: file,
            line: line
        )
    }

    @inline(never)
    public static func invalidASN1IntegerEncoding(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .invalidASN1IntegerEncoding,
            reason: reason,
            fileID: file,
            line: line
        )
    }

    @inline(never)
    public static func truncatedASN1Field(
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .truncatedASN1Field,
            reason: "",
            fileID: file,
            line: line
        )
    }

    @inline(never)
    public static func unsupportedFieldLength(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .unsupportedFieldLength,
            reason: reason,
            fileID: file,
            line: line
        )
    }

    @inline(never)
    public static func invalidStringRepresentation(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .invalidStringRepresentation,
            reason: reason,
            fileID: file,
            line: line
        )
    }

    @inline(never)
    public static func tooFewOIDComponents(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.`1`.Error {
        return ISO.`8824`.`1`.Error(
            code: .tooFewOIDComponents,
            reason: reason,
            fileID: file,
            line: line
        )
    }
}
