import Foundation

enum TimeFormatting {
    static func formattedTime(for city: WorldCity, at date: Date = .now, style: DateFormatter.Style = .short) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = city.timeZone
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateStyle = .none
        formatter.timeStyle = style
        return formatter.string(from: date)
    }

    static func formattedDate(for city: WorldCity, at date: Date = .now) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = city.timeZone
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateFormat = "EEE d MMM"
        return formatter.string(from: date).capitalized
    }

    static func utcOffset(for city: WorldCity, at date: Date = .now) -> String {
        let offset = city.timeZone.secondsFromGMT(for: date)
        let hours = offset / 3600
        let minutes = abs(offset / 60) % 60
        let sign = hours >= 0 ? "+" : "-"
        return String(format: "UTC%@%d:%02d", sign, abs(hours), minutes)
    }

    static func offsetDescription(for city: WorldCity, at date: Date = .now, relativeTo reference: TimeZone = .current) -> String {
        let cityOffset = city.timeZone.secondsFromGMT(for: date)
        let referenceOffset = reference.secondsFromGMT(for: date)
        let differenceHours = (cityOffset - referenceOffset) / 3600

        if differenceHours == 0 {
            return "Stesso orario"
        }

        let sign = differenceHours > 0 ? "+" : ""
        return abs(differenceHours) == 1
            ? "\(sign)\(differenceHours) ora"
            : "\(sign)\(differenceHours) ore"
    }
}
