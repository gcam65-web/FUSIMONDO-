import SwiftUI
import WidgetKit

struct FUSIMONDOWidgetEntryView: View {
    @Environment(\.widgetFamily) private var family
    let entry: FUSIMONDOWidgetEntry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(city: entry.localCity, date: entry.date)
        case .systemMedium:
            MediumWidgetView(cities: Array(entry.cities.prefix(3)), date: entry.date)
        case .systemLarge:
            LargeWidgetView(
                localCity: entry.localCity,
                cities: Array(entry.cities.prefix(5)),
                date: entry.date
            )
        default:
            SmallWidgetView(city: entry.localCity, date: entry.date)
        }
    }
}

// MARK: - Small

private struct SmallWidgetView: View {
    let city: WorldCity
    let date: Date

    var body: some View {
        ZStack {
            WidgetBackground()

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(city.flag)
                        .font(.title2)
                    Text(city.name)
                        .font(.caption.bold())
                        .lineLimit(1)
                    Spacer()
                }

                Spacer()

                Text(date, style: .time)
                    .font(.system(size: 36, weight: .thin, design: .rounded))
                    .monospacedDigit()
                    .environment(\.timeZone, city.timeZone)

                Text(TimeFormatting.utcOffset(for: city, at: date))
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

// MARK: - Medium

private struct MediumWidgetView: View {
    let cities: [WorldCity]
    let date: Date

    var body: some View {
        ZStack {
            WidgetBackground()

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "globe.europe.africa.fill")
                        .foregroundStyle(.cyan)
                    Text("FUSIMONDO")
                        .font(.caption.bold())
                    Spacer()
                }

                if cities.isEmpty {
                    Text("Aggiungi città nell'app")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(cities) { city in
                        WidgetCityRow(city: city, date: date)
                    }
                }
            }
            .padding()
        }
    }
}

// MARK: - Large

private struct LargeWidgetView: View {
    let localCity: WorldCity
    let cities: [WorldCity]
    let date: Date

    var body: some View {
        ZStack {
            WidgetBackground()

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "globe.europe.africa.fill")
                        .foregroundStyle(.cyan)
                    Text("FUSIMONDO")
                        .font(.headline)
                    Spacer()
                    Text(date, style: .time)
                        .font(.caption.monospacedDigit())
                        .environment(\.timeZone, localCity.timeZone)
                }

                Divider().opacity(0.3)

                WidgetCityRow(city: localCity, date: date, isLocal: true)

                if !cities.isEmpty {
                    Divider().opacity(0.3)

                    ForEach(cities) { city in
                        WidgetCityRow(city: city, date: date)
                    }
                }
            }
            .padding()
        }
    }
}

// MARK: - Shared row

private struct WidgetCityRow: View {
    let city: WorldCity
    let date: Date
    var isLocal: Bool = false

    var body: some View {
        HStack(spacing: 10) {
            Text(city.flag)
                .font(.body)

            VStack(alignment: .leading, spacing: 1) {
                Text(isLocal ? "Il tuo orario" : city.name)
                    .font(.caption.bold())
                    .lineLimit(1)
                Text(isLocal ? city.name : city.country)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 1) {
                Text(date, style: .time)
                    .font(.subheadline.bold())
                    .monospacedDigit()
                    .environment(\.timeZone, city.timeZone)

                if !isLocal {
                    Text(TimeFormatting.offsetDescription(for: city, at: date))
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

// MARK: - Background

private struct WidgetBackground: View {
    var body: some View {
        ContainerRelativeShape()
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.08, green: 0.12, blue: 0.24),
                        Color(red: 0.12, green: 0.18, blue: 0.32)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
    }
}

#Preview(as: .systemSmall) {
    FUSIMONDOWidget()
} timeline: {
    FUSIMONDOWidgetEntry(
        date: .now,
        localCity: WorldCity.catalog[0],
        cities: Array(WorldCity.catalog.prefix(3))
    )
}

#Preview(as: .systemMedium) {
    FUSIMONDOWidget()
} timeline: {
    FUSIMONDOWidgetEntry(
        date: .now,
        localCity: WorldCity.catalog[0],
        cities: Array(WorldCity.catalog.prefix(3))
    )
}

#Preview(as: .systemLarge) {
    FUSIMONDOWidget()
} timeline: {
    FUSIMONDOWidgetEntry(
        date: .now,
        localCity: WorldCity.catalog[0],
        cities: Array(WorldCity.catalog.prefix(5))
    )
}
