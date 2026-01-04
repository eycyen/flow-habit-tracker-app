//
//  EditHabitView.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 8.10.2025.
//

import SwiftUI

struct EditHabitView: View {
    @Binding var habit: Habit
    
    @EnvironmentObject var habitVM: HabitListViewModel
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var tempHabit: Habit
    
    let hours = Array(0...23)
    let minutes = Array(0...59)

       init(habit: Binding<Habit>) {
           self._habit = habit
           _tempHabit = State(initialValue: habit.wrappedValue)
       }
    
    var body: some View {
        NavigationView {
            List {
                Section("Habit Information"){
                    TextField("Habit name...", text: $tempHabit.title)
                }
                
                Section("Select Days") {
                    ForEach(Calendar.Weekday.allCases) { day in
                        HStack {
                            Text(day.rawValue)
                            Spacer()
                            // Eğer bu gün seçilmişse, checkmark göster
                            if tempHabit.selectedDays.contains(day) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                        .contentShape(Rectangle()) // Tüm satırı dokunulabilir yap
                        .onTapGesture {
                            habitVM.toggleDay(for: &tempHabit, day: day)
                        }
                    }
                }
                
                Section("Select Duration") {
                    HStack {
                        
                        VStack {
                            Text("Hour")
                                .font(.caption)
                                .foregroundStyle(Color.secondary)
                            
                            Picker("Hour", selection: $tempHabit.hours) {
                                ForEach(hours,id : \.self) { hour in
                                    Text("\(hour)h").tag(hour)
                                    
                                }
                            }
                            .pickerStyle(WheelPickerStyle())
                        }
                        
                        VStack {
                            Text("Minute")
                                .font(.caption)
                                .foregroundStyle(Color.secondary)
                            
                            Picker("Minutes", selection: $tempHabit.minutes) {
                                ForEach(minutes,id : \.self) { minute in
                                    Text("\(minute)m").tag(minute)
                                }
                            }
                            .pickerStyle(WheelPickerStyle())
                        }
                    }
                    
                }
            }
            .navigationTitle("Edit habit")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        habit = tempHabit
                        habitVM.saveHabits()
                        dismiss()
                    } label: {
                        Text("Save")
                    }
                    .disabled(tempHabit.title.isEmpty || (tempHabit.hours == 0 && tempHabit.minutes == 0) || tempHabit.selectedDays.isEmpty)
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                    }
                }
            }
        }
    }
}

//#Preview {
//    EditHabitView()
//        .environmentObject(HabitListViewModel())
//}
