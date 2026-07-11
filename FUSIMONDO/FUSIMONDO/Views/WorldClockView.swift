import SwiftUI

struct WorldClockView: View {
    @EnvironmentObject private var store: TimeZoneStore
    @State private var showingCityPicker = false
    @State private var selectedCity: WorldCity?

    var body: some View {
        NavigationStack {
            ZStack {
                backgroundGradient

                ScrollView {
                    VStack(spacing: 20) {
                        localTimeCard

                        if store.selectedCities.isEmpty {
                            emptyState
                        } else {
                            cityList
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("FUSIMONDO")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingCityPicker = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .symbolRenderingMode(.hierarchical)
                    }
                    .accessibilityLabel("Aggiungi città")
                }
            }
            .sheet(isPresented: $showingCityPicker) {
                CityPickerView()
            }
            .sheet(item: $selectedCity) { city in
                TimeDetailView(city: city)
            }
        }
    }

    private var backgroundGradient: some View {
        LinearGradient(
            colors: [
                Color(red: 0.05, green: 0.08, blue: 0.18),
                Color(red: 0.10, green: 0.15, blue: 0.30),
                Color(red: 0.08, green: 0.12, blue: 0.22)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var localTimeCard: some View {
        VStack(spacing: 8) {
            HStack {
                Text(store.localCity.flag)
                    .font(.largeTitle)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Il tuo orario locale")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(store.localCity.name)
                        .font(.headline)
                }
                Spacer()
                Text(store.utcOffset(for: store.localCity))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.ultraThinMaterial, in: Capsule())
            }

            Text(store.formattedTime(for: store.localCity, style: .medium))
                .font(.system(size: 48, weight: .thin, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())

            Text(store.formattedDate(for: store.localCity))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                colors: [.white.opacity(0.3), .clear],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                }
        }
    }

    private var cityList: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mondo")
                .font(.title3.bold())
                .foregroundStyle(.primary)

            ForEach(store.selectedCities) { city in
                CityRowView(city: city)
                    .onTapGesture {
                        selectedCity = city
                    }
                    .contextMenu {
                        Button(role: .destructive) {
                            withAnimation {
                                store.removeCity(city)
                            }
                        } label: {
                            Label("Rimuovi", systemImage: "trash")
                        }
                    }
            }
            .onMove { source, destination in
                store.moveCity(from: source, to: destination)
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "globe.europe.africa.fill")
                .font(.system(size: 56))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.blue, .cyan],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Text("Nessuna città selezionata")
                .font(.headline)

            Text("Tocca + per aggiungere città\ne vedere l'ora locale nel mondo")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                showingCityPicker = true
            } label: {
                Label("Aggiungi città", systemImage: "plus")
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            .tint(.cyan)
        }
        .padding(40)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    WorldClockView()
        .environmentObject(TimeZoneStore())
}
