import WidgetKit
import SwiftUI

struct FUSIMONDOWidget: Widget {
    let kind = "FUSIMONDOWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: FUSIMONDOWidgetProvider()) { entry in
            FUSIMONDOWidgetEntryView(entry: entry)
                .containerBackground(for: .widget) {
                    Color(red: 0.08, green: 0.12, blue: 0.24)
                }
        }
        .configurationDisplayName("Orologio mondiale")
        .description("Visualizza l'ora locale e le tue città preferite.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

@main
struct FUSIMONDOWidgetBundle: WidgetBundle {
    var body: some Widget {
        FUSIMONDOWidget()
    }
}
