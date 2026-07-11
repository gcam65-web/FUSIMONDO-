import SwiftUI

@main
struct FUSIMONDOApp: App {
    @StateObject private var store = TimeZoneStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
