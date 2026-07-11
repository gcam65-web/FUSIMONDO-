import SwiftUI

struct TimeDetailView: View {
    @EnvironmentObject private var store: TimeZoneStore
    @Environment(\.dismiss) private var dismiss
    let city: WorldCity

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.05, green: 0.10, blue: 0.25),
                        Color(red: 0.10, green: 0.20, blue: 0.35)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 32) {
                    Text(city.flag)
                        .font(.system(size: 80))

                    VStack(spacing: 8) {
                        Text(city.name)
                            .font(.largeTitle.bold())
                        Text(city.country)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }

                    VStack(spacing: 4) {
                        Text(store.formattedTime(for: city, style: .medium))
                            .font(.system(size: 64, weight: .thin, design: .rounded))
                            .monospacedDigit()
                            .contentTransition(.numericText())

                        Text(store.formattedDate(for: city))
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }

                    VStack(spacing: 16) {
                        detailRow(
                            icon: "clock.arrow.circlepath",
                            title: "Fuso orario",
                            value: store.utcOffset(for: city)
                        )
                        detailRow(
                            icon: "arrow.left.arrow.right",
                            title: "Rispetto a te",
                            value: store.offsetDescription(for: city)
                        )
                        detailRow(
                            icon: "globe",
                            title: "Identificatore",
                            value: city.timeZoneIdentifier
                        )
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                    Spacer()
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Chiudi") {
                        dismiss()
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private func detailRow(icon: String, title: String, value: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(.cyan)
                .frame(width: 28)
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.subheadline.monospacedDigit())
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    TimeDetailView(city: WorldCity.catalog[0])
        .environmentObject(TimeZoneStore())
}
