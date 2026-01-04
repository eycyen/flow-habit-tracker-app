import SwiftUI

final class HabitListViewModel: ObservableObject {
    @Published var habitList: [Habit] = [
        Habit(title: "Exercise 🏃‍♂️"),
        Habit(title: "Read a book 📚"),
        Habit(title: "Meditate 🧘"),
        Habit(title: "Drink water 🧊"),
        Habit(title: "Sleep early 🌙"),
        Habit(title: "Eat healthy 🥗"),
        Habit(title: "Practice gratitude 🙏"),
        Habit(title: "Learn something new 💡"),
        Habit(title: "Spend time outdoors 🌳"),
        Habit(title: "Limit screen time 📵")
    ]
    
    @Published var currentDate = Date()
    private var timer: Timer?
    
    init() {
            // Dakikada bir kontrol et (gün değişimini yakalamak için)
            timer = Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { [weak self] _ in
                let now = Date()
                let calendar = Calendar.current
                if !calendar.isDate(self?.currentDate ?? now, inSameDayAs: now) {
                    self?.currentDate = now
                }
            }
        }

        deinit {
            timer?.invalidate()
        }
    
    func addHabit(title: String) {
        habitList.append(Habit(title: title))
    }
    
    func saveHabits() {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(habitList)
            UserDefaults.standard.set(data, forKey: "habitsKey")
        } catch {
            print("Data couldn't encoded")
        }
    }
    
    func loadHabits() {
        guard let data = UserDefaults.standard.data(forKey: "habitsKey") else { return }

        do {
            let decoder = JSONDecoder()
            habitList = try decoder.decode([Habit].self, from: data)
        } catch {
            print("Data couldn't decoded")
        }
    }
    
    func toggleDay(for habit: inout Habit, day: Calendar.Weekday) {
            if let index = habit.selectedDays.firstIndex(of: day) {
                habit.selectedDays.remove(at: index)
            } else {
                habit.selectedDays.append(day)
            }
        }
}
