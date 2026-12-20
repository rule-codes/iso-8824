extension ISO.`8824` {

    public struct Error: Swift::Error, Hashable, CustomStringConvertible {
        public let code: Code

        @usableFromInline
        let reason: String

        @usableFromInline
        let file: String

        @usableFromInline
        let line: UInt

        @usableFromInline
        let identifier: ISO.`8824`.Identifier?

        @usableFromInline
        init(
            code: Code,
            reason: String,
            file: String,
            line: UInt,
            identifier: ISO.`8824`.Identifier? = nil
        ) {
            self.code = code
            self.reason = reason
            self.file = file
            self.line = line
            self.identifier = identifier
        }
    }
}

extension ISO.`8824`.Error {

    public static func == (lhs: ISO.`8824`.Error, rhs: ISO.`8824`.Error) -> Bool {
        lhs.code == rhs.code
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.code)
    }

    public var description: String {
        var text = "ISO.8824.Error."
        text.reserveCapacity(128 + self.reason.utf8.count + self.file.utf8.count)
        text += self.code.description
        text += ": "
        if let identifier = self.identifier {
            text += identifier.description
        } else {
            text += self.reason
        }
        text += " "
        text += self.file
        text += ":"
        text += String(self.line)
        return text
    }

    @inline(never)
    public static func unexpectedFieldType(
        _ identifier: ISO.`8824`.Identifier,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .unexpectedFieldType,
            reason: "",
            file: file,
            line: line,
            identifier: identifier
        )
    }

    @inline(never)
    public static func invalidASN1Object(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .invalidASN1Object,
            reason: reason,
            file: file,
            line: line
        )
    }

    @inline(never)
    public static func invalidASN1IntegerEncoding(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .invalidASN1IntegerEncoding,
            reason: reason,
            file: file,
            line: line
        )
    }

    @inline(never)
    public static func truncatedASN1Field(
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .truncatedASN1Field,
            reason: "",
            file: file,
            line: line
        )
    }

    @inline(never)
    public static func unsupportedFieldLength(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .unsupportedFieldLength,
            reason: reason,
            file: file,
            line: line
        )
    }

    @inline(never)
    public static func invalidStringRepresentation(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .invalidStringRepresentation,
            reason: reason,
            file: file,
            line: line
        )
    }

    @inline(never)
    public static func tooFewOIDComponents(
        reason: String,
        file: String = #fileID,
        line: UInt = #line
    ) -> ISO.`8824`.Error {
        return ISO.`8824`.Error(
            code: .tooFewOIDComponents,
            reason: reason,
            file: file,
            line: line
        )
    }
}
