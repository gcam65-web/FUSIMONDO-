import SwiftUI

struct CityPickerView: View {
    @EnvironmentObject private var store: TimeZoneStore
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private var filteredCities: [WorldCity] {
        if searchText.isEmpty {
            return WorldCity.catalog
        }
        let query = searchText.lowercased()
        return WorldCity.catalog.filter {
            $0.name.lowercased().contains(query) ||
            $0.country.lowercased().contains(query) ||
            $0.timeZoneIdentifier.lowercased().contains(query)
        }
    }

    private var groupedCities: [(String, [WorldCity])] {
        let grouped = Dictionary(grouping: filteredCities) { city -> String in
            String(city.name.prefix(1)).uppercased()
        }
        return grouped.sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(groupedCities, id: \.0) { letter, cities in
                    Section(letter) {
                        ForEach(cities) { city in
                            cityRow(city)
                        }
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Cerca città o paese")
            .navigationTitle("Seleziona città")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Chiudi") {
                        dismiss()
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func cityRow(_ city: WorldCity) -> some View {
        let isSelected = store.contains(city)

        Button {
            if isSelected {
                store.removeCity(city)
            } else {
                store.addCity(city)
            }
        } label: {
            HStack(spacing: 12) {
                Text(city.flag)
                    .font(.title2)

                VStack(alignment: .leading, spacing: 2) {
                    Text(city.name)
                        .font(.body)
                        .foregroundStyle(.primary)
                    Text("\(city.country) · \(store.utcOffset(for: city))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(store.formattedTime(for: city, style: .short))
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isSelected ? .cyan : .secondary)
                    .font(.title3)
            }
        }
        .accessibilityLabel("\(city.displayName), \(isSelected ? "selezionata" : "non selezionata")")
    }
}

#Preview {
    CityPickerView()
        .environmentObject(TimeZoneStore())
}
