import SwiftUI

struct SettingsView: View {
    @StateObject private var notificationManager = NotificationManager()
    @EnvironmentObject var habitVM: HabitListViewModel
    @State private var date = Date()
    @AppStorage("notificationHour") private var storedHour = 20
    @AppStorage("notificationMinute") private var storedMinute = 0
    @AppStorage("name") var name = ""
    
    var body: some View {
        Form {
            
            Section("Name") {
                TextField("Type here...", text: $name)
            }
            
            Section("Notifications") {
                Toggle("Enable notifications", isOn: $notificationManager.notificationsEnabled)
                    .toggleStyle(SwitchToggleStyle(tint: .blue))
                
                if notificationManager.notificationsEnabled {
                    DatePicker("Pick an hour to remind", selection: $date, displayedComponents: [.hourAndMinute])
                        .onChange(of: date) { _, newValue in
                            let calendar = Calendar.current
                            let hour = calendar.component(.hour, from: newValue)
                            let minute = calendar.component(.minute, from: newValue)
                            storedHour = hour
                            storedMinute = minute
                            
                            if habitVM.habitList.filter({ !$0.isDoneToday && $0.isSelected }).count > 0 {
                                notificationManager.scheduleDailyNotification(hour: hour, minute: minute)
                            }
                        }
                        .onAppear {
                            // Saklanan saati yükle
                            var components = DateComponents()
                            components.hour = storedHour
                            components.minute = storedMinute
                            if let savedDate = Calendar.current.date(from: components) {
                                date = savedDate
                            }
                        }
                }
            }
        }
    }
}
