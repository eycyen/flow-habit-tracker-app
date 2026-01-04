//
//  EditHabitViewModel.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 9.10.2025.
//

import Foundation
import SwiftUI

class EditHabitViewModel: ObservableObject {
    
    @Binding var habit: Habit
    
    init(habit: Binding<Habit>) {
            self._habit = habit
        }
    
    func saveHabit() {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(habit)
            UserDefaults.standard.set(data, forKey: "habitKey")
        } catch {
            print("Data couldn't encoded")
        }
    }
    
    func loadHabit() {
        guard let data = UserDefaults.standard.data(forKey: "habitKey") else { return }

        do {
            let decoder = JSONDecoder()
            habit = try decoder.decode(Habit.self, from: data)
        } catch {
            print("Data couldn't decoded")
        }
    }
}
