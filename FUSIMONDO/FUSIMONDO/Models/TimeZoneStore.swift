import Foundation
import Combine

@MainActor
final class TimeZoneStore: ObservableObject {
    @Published private(set) var selectedCities: [WorldCity] = []
    @Published var now: Date = .now

    private let storageKey = "fusimondo.selectedCities"
    private var timer: AnyCancellable?

    init() {
        loadCities()
        startClock()
    }

    var localCity: WorldCity {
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

    func addCity(_ city: WorldCity) {
        guard !selectedCities.contains(where: { $0.id == city.id }) else { return }
        selectedCities.append(city)
        saveCities()
    }

    func removeCity(_ city: WorldCity) {
        selectedCities.removeAll { $0.id == city.id }
        saveCities()
    }

    func moveCity(from source: IndexSet, to destination: Int) {
        selectedCities.move(fromOffsets: source, toOffset: destination)
        saveCities()
    }

    func contains(_ city: WorldCity) -> Bool {
        selectedCities.contains { $0.id == city.id }
    }

    func offsetDescription(for city: WorldCity, relativeTo reference: TimeZone = .current) -> String {
        let cityOffset = city.timeZone.secondsFromGMT(for: now)
        let referenceOffset = reference.secondsFromGMT(for: now)
        let differenceHours = (cityOffset - referenceOffset) / 3600

        if differenceHours == 0 {
            return "Stesso orario"
        }

        let sign = differenceHours > 0 ? "+" : ""
        let hours = abs(differenceHours)
        return hours == 1
            ? "\(sign)\(differenceHours) ora"
            : "\(sign)\(differenceHours) ore"
    }

    func formattedTime(for city: WorldCity, style: DateFormatter.Style = .medium) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = city.timeZone
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateStyle = .none
        formatter.timeStyle = style
        return formatter.string(from: now)
    }

    func formattedDate(for city: WorldCity) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = city.timeZone
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateFormat = "EEEE d MMMM"
        return formatter.string(from: now).capitalized
    }

    func utcOffset(for city: WorldCity) -> String {
        let offset = city.timeZone.secondsFromGMT(for: now)
        let hours = offset / 3600
        let minutes = abs(offset / 60) % 60
        let sign = hours >= 0 ? "+" : "-"
        return String(format: "UTC%@%d:%02d", sign, abs(hours), minutes)
    }

    private func startClock() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] date in
                self?.now = date
            }
    }

    private func loadCities() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let ids = try? JSONDecoder().decode([String].self, from: data) else {
            selectedCities = [
                WorldCity.catalog.first { $0.id == "rome" }!,
                WorldCity.catalog.first { $0.id == "newyork" }!,
                WorldCity.catalog.first { $0.id == "tokyo" }!
            ]
            return
        }

        selectedCities = ids.compactMap { id in
            WorldCity.catalog.first { $0.id == id }
        }
    }

    private func saveCities() {
        let ids = selectedCities.map(\.id)
        if let data = try? JSONEncoder().encode(ids) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}
