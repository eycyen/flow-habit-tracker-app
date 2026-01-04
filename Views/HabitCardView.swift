//
//  HabitCardView.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 8.10.2025.
//

import SwiftUI

struct HabitCardView: View {
    @Binding var habit: Habit
    @EnvironmentObject var navigation: NavigationViewModel
    @State var isSheetPresented: Bool = false
    @State var showAlert: Bool = false
    
    var body: some View {
        VStack (alignment: .leading, spacing: 12) {
            
            HStack {
                Text(habit.title)
                    .font(.headline)
            }
            
            HStack {
                HStack {
                    Image(systemName: "calendar")
                    Text("Days: " + habit.selectedDays.map { $0.rawValue.prefix(3) }.joined(separator: ", "))
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()
                
                // Clock/Target kısmı
                HStack {
                    Image(systemName: "clock")
                    
                    if habit.hours > 0 && habit.minutes > 0 {
                        Text("Target: \(habit.hours) hour(s) and \(habit.minutes) minute(s)")
                    }
                    else if (habit.hours == 0 && habit.minutes > 0) {
                        Text("Target: \(habit.minutes) minute(s)")
                    }
                    else if (habit.hours > 0 && habit.minutes == 0) {
                        Text("Target: \(habit.hours) hour(s)")
                    }
                }
                
                Spacer()
                
                // Streak kısmı
                HStack(spacing: 4) {
                    ZStack {
                        Text("🔥")
                            .font(.title3)
                            .opacity(habit.isDoneToday ? 1 : 0)
                            .offset(y: habit.isDoneToday ? 0 : 20)
                        
                        Image(systemName: "flame")
                            .opacity(habit.isDoneToday ? 0 : 1)
                            .offset(y: habit.isDoneToday ? -20 : 0)
                    }
                    .frame(width: 20, height: 20)
                    
                    Text("\(habit.streak)")
                }
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(habit.isDoneToday ? Color.green.opacity(0.1) : Color.blue.opacity(0.1))
        )
        .padding(.horizontal)
        .contentShape(Rectangle())
        .onTapGesture {
            if habit.isTodaySelected && !habit.isDoneToday {
                isSheetPresented = true
            }
            else if !habit.isTodaySelected {
                showAlert = true
            }
        }
        .alert("Error", isPresented: $showAlert) {
            Button("Okay",role: .cancel) { }
        } message: {
            Text("This habit is not assigned for today!")
        }
        .sheet(isPresented: $isSheetPresented, content: {
            TimerView(habit: $habit)
        })
        .onLongPressGesture(perform: {
            navigation.push(.analyze)
        })
    }
}
