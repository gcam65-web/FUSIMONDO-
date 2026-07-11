import SwiftUI

struct CityRowView: View {
    @EnvironmentObject private var store: TimeZoneStore
    let city: WorldCity

    var body: some View {
        HStack(spacing: 16) {
            Text(city.flag)
                .font(.title)

            VStack(alignment: .leading, spacing: 4) {
                Text(city.name)
                    .font(.headline)
                Text(city.country)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(store.formattedTime(for: city, style: .short))
                    .font(.title2.bold())
                    .monospacedDigit()
                    .contentTransition(.numericText())

                Text(store.offsetDescription(for: city))
                    .font(.caption)
                    .foregroundStyle(offsetColor)
            }
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(city.displayName), \(store.formattedTime(for: city)), \(store.offsetDescription(for: city))")
    }

    private var offsetColor: Color {
        let cityOffset = city.timeZone.secondsFromGMT(for: store.now)
        let localOffset = TimeZone.current.secondsFromGMT(for: store.now)
        let diff = cityOffset - localOffset

        if diff == 0 { return .green }
        if diff > 0 { return .orange }
        return .blue
    }
}

#Preview {
    CityRowView(city: WorldCity.catalog[0])
        .environmentObject(TimeZoneStore())
        .padding()
        .background(Color.black)
}
