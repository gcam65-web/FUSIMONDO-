import Foundation
import Combine
import WidgetKit

@MainActor
final class TimeZoneStore: ObservableObject {
    @Published private(set) var selectedCities: [WorldCity] = []
    @Published var now: Date = .now

    private var timer: AnyCancellable?

    init() {
        selectedCities = CityStorage.loadSelectedCities()
        startClock()
    }

    var localCity: WorldCity {
        CityStorage.localCity()
    }

    func addCity(_ city: WorldCity) {
        guard !selectedCities.contains(where: { $0.id == city.id }) else { return }
        selectedCities.append(city)
        persistAndReloadWidget()
    }

    func removeCity(_ city: WorldCity) {
        selectedCities.removeAll { $0.id == city.id }
        persistAndReloadWidget()
    }

    func moveCity(from source: IndexSet, to destination: Int) {
        selectedCities.move(fromOffsets: source, toOffset: destination)
        persistAndReloadWidget()
    }

    func contains(_ city: WorldCity) -> Bool {
        selectedCities.contains { $0.id == city.id }
    }

    func offsetDescription(for city: WorldCity, relativeTo reference: TimeZone = .current) -> String {
        TimeFormatting.offsetDescription(for: city, at: now, relativeTo: reference)
    }

    func formattedTime(for city: WorldCity, style: DateFormatter.Style = .medium) -> String {
        TimeFormatting.formattedTime(for: city, at: now, style: style)
    }

    func formattedDate(for city: WorldCity) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = city.timeZone
        formatter.locale = Locale(identifier: "it_IT")
        formatter.dateFormat = "EEEE d MMMM"
        return formatter.string(from: now).capitalized
    }

    func utcOffset(for city: WorldCity) -> String {
        TimeFormatting.utcOffset(for: city, at: now)
    }

    private func startClock() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] date in
                self?.now = date
            }
    }

    private func persistAndReloadWidget() {
        CityStorage.saveSelectedCities(selectedCities)
        WidgetCenter.shared.reloadTimelines(ofKind: "FUSIMONDOWidget")
    }
}
