import Foundation

final class NavigationViewModel: ObservableObject {
    @Published var path: [Route] = []

    @Published var rootRoute: Route = .welcome

        init() {
            // Uygulama açıldığında, kullanıcı setup'ı tamamlamış mı kontrol et
            if UserDefaults.standard.bool(forKey: "hasCompletedSetup") {
                rootRoute = .dashboard
            } else {
                rootRoute = .welcome
            }
        }
    
    func push(_ route: Route) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func setRoot(_ route: Route) {
        path.removeAll()
    }
}
