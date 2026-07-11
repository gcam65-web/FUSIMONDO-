import WidgetKit

struct FUSIMONDOWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> FUSIMONDOWidgetEntry {
        entry(at: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (FUSIMONDOWidgetEntry) -> Void) {
        completion(entry(at: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FUSIMONDOWidgetEntry>) -> Void) {
        let now = Date.now
        var entries: [FUSIMONDOWidgetEntry] = []

        for minuteOffset in 0..<60 {
            let entryDate = Calendar.current.date(byAdding: .minute, value: minuteOffset, to: now) ?? now
            entries.append(entry(at: entryDate))
        }

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }

    private func entry(at date: Date) -> FUSIMONDOWidgetEntry {
        FUSIMONDOWidgetEntry(
            date: date,
            localCity: CityStorage.localCity(),
            cities: CityStorage.loadSelectedCities()
        )
    }
}
