import Foundation

struct WorldCity: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let country: String
    let timeZoneIdentifier: String
    let flag: String

    var timeZone: TimeZone {
        TimeZone(identifier: timeZoneIdentifier) ?? .current
    }

    var displayName: String {
        "\(name), \(country)"
    }
}

extension WorldCity {
    static let catalog: [WorldCity] = [
        WorldCity(id: "rome", name: "Roma", country: "Italia", timeZoneIdentifier: "Europe/Rome", flag: "🇮🇹"),
        WorldCity(id: "london", name: "Londra", country: "Regno Unito", timeZoneIdentifier: "Europe/London", flag: "🇬🇧"),
        WorldCity(id: "paris", name: "Parigi", country: "Francia", timeZoneIdentifier: "Europe/Paris", flag: "🇫🇷"),
        WorldCity(id: "berlin", name: "Berlino", country: "Germania", timeZoneIdentifier: "Europe/Berlin", flag: "🇩🇪"),
        WorldCity(id: "madrid", name: "Madrid", country: "Spagna", timeZoneIdentifier: "Europe/Madrid", flag: "🇪🇸"),
        WorldCity(id: "moscow", name: "Mosca", country: "Russia", timeZoneIdentifier: "Europe/Moscow", flag: "🇷🇺"),
        WorldCity(id: "istanbul", name: "Istanbul", country: "Turchia", timeZoneIdentifier: "Europe/Istanbul", flag: "🇹🇷"),
        WorldCity(id: "dubai", name: "Dubai", country: "Emirati Arabi", timeZoneIdentifier: "Asia/Dubai", flag: "🇦🇪"),
        WorldCity(id: "mumbai", name: "Mumbai", country: "India", timeZoneIdentifier: "Asia/Kolkata", flag: "🇮🇳"),
        WorldCity(id: "bangkok", name: "Bangkok", country: "Thailandia", timeZoneIdentifier: "Asia/Bangkok", flag: "🇹🇭"),
        WorldCity(id: "singapore", name: "Singapore", country: "Singapore", timeZoneIdentifier: "Asia/Singapore", flag: "🇸🇬"),
        WorldCity(id: "hongkong", name: "Hong Kong", country: "Cina", timeZoneIdentifier: "Asia/Hong_Kong", flag: "🇭🇰"),
        WorldCity(id: "shanghai", name: "Shanghai", country: "Cina", timeZoneIdentifier: "Asia/Shanghai", flag: "🇨🇳"),
        WorldCity(id: "tokyo", name: "Tokyo", country: "Giappone", timeZoneIdentifier: "Asia/Tokyo", flag: "🇯🇵"),
        WorldCity(id: "seoul", name: "Seul", country: "Corea del Sud", timeZoneIdentifier: "Asia/Seoul", flag: "🇰🇷"),
        WorldCity(id: "sydney", name: "Sydney", country: "Australia", timeZoneIdentifier: "Australia/Sydney", flag: "🇦🇺"),
        WorldCity(id: "auckland", name: "Auckland", country: "Nuova Zelanda", timeZoneIdentifier: "Pacific/Auckland", flag: "🇳🇿"),
        WorldCity(id: "newyork", name: "New York", country: "USA", timeZoneIdentifier: "America/New_York", flag: "🇺🇸"),
        WorldCity(id: "chicago", name: "Chicago", country: "USA", timeZoneIdentifier: "America/Chicago", flag: "🇺🇸"),
        WorldCity(id: "denver", name: "Denver", country: "USA", timeZoneIdentifier: "America/Denver", flag: "🇺🇸"),
        WorldCity(id: "losangeles", name: "Los Angeles", country: "USA", timeZoneIdentifier: "America/Los_Angeles", flag: "🇺🇸"),
        WorldCity(id: "toronto", name: "Toronto", country: "Canada", timeZoneIdentifier: "America/Toronto", flag: "🇨🇦"),
        WorldCity(id: "mexicocity", name: "Città del Messico", country: "Messico", timeZoneIdentifier: "America/Mexico_City", flag: "🇲🇽"),
        WorldCity(id: "saopaulo", name: "San Paolo", country: "Brasile", timeZoneIdentifier: "America/Sao_Paulo", flag: "🇧🇷"),
        WorldCity(id: "buenosaires", name: "Buenos Aires", country: "Argentina", timeZoneIdentifier: "America/Argentina/Buenos_Aires", flag: "🇦🇷"),
        WorldCity(id: "cairo", name: "Il Cairo", country: "Egitto", timeZoneIdentifier: "Africa/Cairo", flag: "🇪🇬"),
        WorldCity(id: "johannesburg", name: "Johannesburg", country: "Sudafrica", timeZoneIdentifier: "Africa/Johannesburg", flag: "🇿🇦"),
        WorldCity(id: "nairobi", name: "Nairobi", country: "Kenya", timeZoneIdentifier: "Africa/Nairobi", flag: "🇰🇪"),
        WorldCity(id: "honolulu", name: "Honolulu", country: "USA", timeZoneIdentifier: "Pacific/Honolulu", flag: "🇺🇸"),
        WorldCity(id: "reykjavik", name: "Reykjavík", country: "Islanda", timeZoneIdentifier: "Atlantic/Reykjavik", flag: "🇮🇸")
    ]
}
