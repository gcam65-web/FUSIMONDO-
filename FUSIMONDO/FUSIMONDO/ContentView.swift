import SwiftUI

struct ContentView: View {
    var body: some View {
        WorldClockView()
    }
}

#Preview {
    ContentView()
        .environmentObject(TimeZoneStore())
}
