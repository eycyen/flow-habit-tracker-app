import SwiftUI

struct ContentView: View {
    @EnvironmentObject var navigation: NavigationViewModel
    @EnvironmentObject var habitVM: HabitListViewModel
    
    var body: some View {
        NavigationStack(path: $navigation.path) {
            Group {
                switch navigation.rootRoute {
                case .welcome:
                    WelcomeView()
                case .habitList:
                    HabitListView()
                case .dashboard:
                    DashboardView()
                case .analyze:
                    AnalyzeView()
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .welcome:
                    WelcomeView()
                case .habitList:
                    HabitListView()
                case .dashboard:
                    DashboardView()
                case .analyze:
                    AnalyzeView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(NavigationViewModel())
        .environmentObject(HabitListViewModel())
}
