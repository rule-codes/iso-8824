extension ISO.`8824` {

    public struct UTCTime: Hashable, Sendable {
        @usableFromInline var _year: Cardinal
        @usableFromInline var _month: Cardinal
        @usableFromInline var _day: Cardinal
        @usableFromInline var _hours: Cardinal
        @usableFromInline var _minutes: Cardinal
        @usableFromInline var _seconds: Cardinal

        @inlinable
        public init(
            year: Cardinal,
            month: Cardinal,
            day: Cardinal,
            hours: Cardinal,
            minutes: Cardinal,
            seconds: Cardinal
        ) throws(ISO.`8824`.Error) {
            self._year = year
            self._month = month
            self._day = day
            self._hours = hours
            self._minutes = minutes
            self._seconds = seconds

            try self._validate()
        }
    }
}

extension ISO.`8824`.UTCTime {

    @inlinable
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .utcTime
    }

    @inlinable
    public var year: Cardinal {
        self._year
    }

    @inlinable
    public var month: Cardinal {
        self._month
    }

    @inlinable
    public var day: Cardinal {
        self._day
    }

    @inlinable
    public var hours: Cardinal {
        self._hours
    }

    @inlinable
    public var minutes: Cardinal {
        self._minutes
    }

    @inlinable
    public var seconds: Cardinal {
        self._seconds
    }

    @inlinable
    package func _validate() throws(ISO.`8824`.Error) {

        guard self._year >= 1950 && self._year < 2050 else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Invalid year for UTCTime \(self._year)")
        }

        guard let daysInMonth = ISO.`8824`.Time.daysInMonth(self._month, ofYear: self._year) else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid month \(self._month) of year \(self.year) for UTCTime"
            )
        }

        guard self._day >= 1 && self._day <= daysInMonth else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid day \(self._day) of month \(self._month) for UTCTime"
            )
        }

        guard self._hours < 24 else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid hour for UTCTime \(self._hours)"
            )
        }

        guard self._minutes < 60 else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid minute for UTCTime \(self._minutes)"
            )
        }

        guard self._seconds <= 61 else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "Invalid seconds for UTCTime \(self._seconds)"
            )
        }
    }
}

extension ISO.`8824`.UTCTime: Comparable {
    @inlinable
    public static func < (lhs: ISO.`8824`.UTCTime, rhs: ISO.`8824`.UTCTime) -> Bool {
        if lhs.year < rhs.year { return true } else if lhs.year > rhs.year { return false }
        if lhs.month < rhs.month { return true } else if lhs.month > rhs.month { return false }
        if lhs.day < rhs.day { return true } else if lhs.day > rhs.day { return false }
        if lhs.hours < rhs.hours { return true } else if lhs.hours > rhs.hours { return false }
        if lhs.minutes < rhs.minutes {
            return true
        } else if lhs.minutes > rhs.minutes {
            return false
        }
        return lhs.seconds < rhs.seconds
    }
}
