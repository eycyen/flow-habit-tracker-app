//
//  Habit.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 7.10.2025.
//

import Foundation

struct Habit: Identifiable, Codable, Hashable,Equatable {
    var id: UUID = UUID()
    var title: String
    var creationDate: Date = Date()
    var selectedDays: [Calendar.Weekday] = [Calendar.Weekday.monday]
    var isActive: Bool = true
    var progress: [Date: Bool] = [:]
    var isSelected: Bool = false
    var hours = 0
    var minutes = 30
    
    // Bugün için seçili bir gün mü?
    var isTodaySelected: Bool {
        let today = Calendar.current.component(.weekday, from: Date())
        let todayWeekday = Calendar.Weekday.from(calendarWeekday: today)
        return selectedDays.contains(todayWeekday)
    }
    
    // Bugün tamamlandı mı?
    var isDoneToday: Bool {
        get {
            guard isTodaySelected else { return false }
            let today = Calendar.current.startOfDay(for: Date())
            return progress[today] ?? false
        }
        set {
            let today = Calendar.current.startOfDay(for: Date())
            progress[today] = newValue
        }
    }
    
    // Streak hesaplama
    var streak: Int {
        guard !progress.isEmpty else { return 0 }
        
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        var currentStreak = 0
        var checkDate = today

        while true {
            let weekday = calendar.component(.weekday, from: checkDate)
            let currentWeekday = Calendar.Weekday.from(calendarWeekday: weekday)

            if selectedDays.contains(currentWeekday) {
                // Bugünse ve henüz yapılmadıysa streak’i kırma
                if checkDate == today {
                    if progress[checkDate] == true {
                        currentStreak += 1
                    } else {
                        // Bugün yapılmadı ama geçmişi koru (streak bozulmaz)
                        // sadece streak ekleme, devam et
                    }
                } else {
                    // Geçmiş günler için eğer yapılmadıysa streak kırılır
                    if progress[checkDate] == true {
                        currentStreak += 1
                    } else {
                        break
                    }
                }
            }

            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: checkDate) else {
                break
            }
            checkDate = previousDay

            if calendar.dateComponents([.day], from: checkDate, to: today).day ?? 0 > 365 {
                break
            }
        }

        return currentStreak
    }
}

extension Calendar {
    
    enum Weekday: String, CaseIterable, Codable, Hashable, Identifiable {
        case monday = "Monday"
        case tuesday = "Tuesday"
        case wednesday = "Wednesday"
        case thursday = "Thursday"
        case friday = "Friday"
        case saturday = "Saturday"
        case sunday = "Sunday"
        
        var id: String { self.rawValue }
        
        // Calendar'ın weekday değerinden Weekday enum'una dönüşüm
        static func from(calendarWeekday: Int) -> Weekday {
            switch calendarWeekday {
            case 1: return .sunday
            case 2: return .monday
            case 3: return .tuesday
            case 4: return .wednesday
            case 5: return .thursday
            case 6: return .friday
            case 7: return .saturday
            default: return .monday
            }
        }
        
        // Weekday enum'undan Calendar'ın weekday değerine dönüşüm
        var calendarWeekday: Int {
            switch self {
            case .sunday: return 1
            case .monday: return 2
            case .tuesday: return 3
            case .wednesday: return 4
            case .thursday: return 5
            case .friday: return 6
            case .saturday: return 7
            }
        }
    }
}

enum DurationUnit: String, CaseIterable, Codable {
    case minutes = "minutes"
    case hours = "hours"
}
