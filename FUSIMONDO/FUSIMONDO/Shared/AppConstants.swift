import Foundation

enum AppConstants {
    static let appGroupID = "group.com.fusimondo.app"
    static let selectedCitiesKey = "fusimondo.selectedCities"

    static var sharedDefaults: UserDefaults {
        UserDefaults(suiteName: appGroupID) ?? .standard
    }
}
