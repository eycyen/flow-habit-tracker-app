import UserNotifications

func scheduleDailyNotification(hour: Int, minute: Int) {
    let center = UNUserNotificationCenter.current()
    
    // Bildirim içeriği
    let content = UNMutableNotificationContent()
    content.title = "Habit reminder"
    content.body = "Remember to do your tasks today!"
    content.sound = .default
    
    // Tetikleyici: her gün belirli saat
    var dateComponents = DateComponents()
    dateComponents.hour = hour
    dateComponents.minute = minute
    let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
    
    // Request oluştur
    let request = UNNotificationRequest(identifier: "dailyHabitReminder", content: content, trigger: trigger)
    
    // Request’i ekle
    center.add(request) { error in
        if let error = error {
            print("Bildirim planlanamadı: \(error.localizedDescription)")
        } else {
            print("Bildirim başarıyla planlandı")
        }
    }
}
