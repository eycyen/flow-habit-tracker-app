import SwiftUI
import UserNotifications

@main
struct FlowHabitApp: App {
    @StateObject private var navigation = NavigationViewModel()
    @StateObject private var habitVM = HabitListViewModel()
    @StateObject private var notificationManager = NotificationManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(navigation)
                .environmentObject(habitVM)
                .environmentObject(notificationManager)
        }
    }
}
