import SwiftUI
import UserNotifications

class NotificationManager: ObservableObject {
    @Published var notificationsEnabled: Bool = false {
        didSet {
            if notificationsEnabled {
                requestPermissionAndSchedule()
            } else {
                removeScheduledNotifications()
            }
        }
    }
    
    init() {
        // Uygulama açıldığında izin durumunu kontrol et
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.notificationsEnabled = (settings.authorizationStatus == .authorized)
            }
        }
    }
    
    // Bildirim izni iste ve planla
    func requestPermissionAndSchedule() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                self.scheduleDailyNotification(hour: 20, minute: 0)
            } else {
                DispatchQueue.main.async {
                    self.notificationsEnabled = false
                }
            }
        }
    }
    
    // Günlük bildirim planla
    func scheduleDailyNotification(hour: Int, minute: Int) {
        let content = UNMutableNotificationContent()
        content.title = "Habit Reminder"
        content.body = "You didn't finish today's task!"
        content.sound = .default
        
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        let request = UNNotificationRequest(
            identifier: "dailyHabitReminder",
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request)
    }
    
    // Tüm planlanmış bildirimleri sil
    func removeScheduledNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
