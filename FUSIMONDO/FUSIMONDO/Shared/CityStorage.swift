import Foundation

enum CityStorage {
    static func loadSelectedCities() -> [WorldCity] {
        guard let data = AppConstants.sharedDefaults.data(forKey: AppConstants.selectedCitiesKey),
              let ids = try? JSONDecoder().decode([String].self, from: data) else {
            return defaultCities
        }

        let cities = ids.compactMap { id in
            WorldCity.catalog.first { $0.id == id }
        }

        return cities.isEmpty ? defaultCities : cities
    }

    static func saveSelectedCities(_ cities: [WorldCity]) {
        let ids = cities.map(\.id)
        if let data = try? JSONEncoder().encode(ids) {
            AppConstants.sharedDefaults.set(data, forKey: AppConstants.selectedCitiesKey)
        }
    }

    static var defaultCities: [WorldCity] {
        ["rome", "newyork", "tokyo"].compactMap { id in
            WorldCity.catalog.first { $0.id == id }
        }
    }

    static func localCity() -> WorldCity {
        let identifier = TimeZone.current.identifier
        if let match = WorldCity.catalog.first(where: { $0.timeZoneIdentifier == identifier }) {
            return match
        }
        return WorldCity(
            id: "local",
            name: "Posizione attuale",
            country: TimeZone.current.identifier,
            timeZoneIdentifier: identifier,
            flag: "📍"
        )
    }
}
