import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject var navigation: NavigationViewModel
    @AppStorage("name") private var name: String = ""
    @AppStorage("isNameEntered") var isNameEntered: Bool = false

    var body: some View {
        NavigationView() {
            VStack(spacing: 24) {
                Text("Please enter your name to start!")
                
                TextField("Enter your name...", text: $name)
                    .padding()
                    .background(
                        Color.gray,
                        in: RoundedRectangle(cornerRadius: 25)
                    )
                Button("Continue") {
                    navigation.push(.habitList)
                    isNameEntered.toggle()
                }
                .disabled(name.isEmpty)
            }
            .padding()
            .navigationTitle("Welcome to flow habit!")
        }
    }
}

#Preview {
    WelcomeView()
        .environmentObject(NavigationViewModel())
        .environmentObject(HabitListViewModel())
}
