import SwiftUI

struct HabitListView: View {
    @EnvironmentObject var navigation: NavigationViewModel
    @EnvironmentObject var habitVM: HabitListViewModel
    @State var isPresentingSheet: Bool = false
    @AppStorage("isHabitsSelected") var isHabitsSelected = false

    var body: some View {
            List {
                ForEach($habitVM.habitList) { $habit in
                    HStack {
                        Text($habit.title.wrappedValue)
                        Spacer()
                        if habit.isSelected {
                            Image(systemName: "checkmark.circle.fill")
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        habit.isSelected.toggle()
                    }
                    .onChange(of: habit.isSelected) {
                        habit.hours = 0
                        habit.minutes = 30
                        habit.selectedDays.removeAll()
                        habit.selectedDays.append(Calendar.Weekday.monday)
                        habit.isDoneToday = false
                        habit.progress[Calendar.current.startOfDay(for: Date())] = false
                    }
                }
                .onDelete { indexSet in
                    habitVM.habitList.remove(atOffsets: indexSet)
                    habitVM.saveHabits()
                }
            }
            .navigationTitle("Select Habits")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        isPresentingSheet = true
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Next") {
                        UserDefaults.standard.set(true, forKey: "hasCompletedSetup")
                        navigation.push(.dashboard)
                        habitVM.saveHabits()
                    }

                }
                
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        navigation.pop()
                        isHabitsSelected = false
                    } label: {
                        Image(systemName: "chevron.left")
                    }

                }
            }
            .sheet(isPresented: $isPresentingSheet, content: {
                AddHabbitView(habitVM: _habitVM)
                    .environmentObject(habitVM)
        })
            .navigationBarBackButtonHidden(true)
        }
    }

#Preview {
    HabitListView()
        .environmentObject(NavigationViewModel())
        .environmentObject(HabitListViewModel())
}
