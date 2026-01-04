import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var habitVM: HabitListViewModel
    @EnvironmentObject var navigation: NavigationViewModel
    @State private var selectedHabit: Habit? = nil
    @StateObject private var viewModel = DashboardViewModel()
    @AppStorage("name") var userName: String = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                List {
                    Section {
                        ForEach($habitVM.habitList) { $habit in
                            if habit.isSelected {
                                HabitCardView(habit: $habit)
                                    .onChange(of: habit) {
                                        habitVM.saveHabits()
                                    }
                                    .padding(.vertical, 8)
                                    .listRowInsets(EdgeInsets()) // sıfır kenar boşluğu
                                    .listRowBackground(Color.clear) // kartın kendi rengini koru
                                    .listRowSeparator(.hidden) // çizgileri kaldır
                                    .swipeActions(edge: .trailing) {
                                        Button {
                                            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                                                habit.isDoneToday = true
                                                habit.progress[Calendar.current.startOfDay(for: Date())] = true
                                            }
                                        } label: {
                                            Label("Done", systemImage: "checkmark.circle.fill")
                                        }
                                        .disabled(!habit.isTodaySelected || habit.isDoneToday)
                                        .tint(habit.isTodaySelected && !habit.isDoneToday ? .green : .gray)
                                        
                                        Button {
                                            selectedHabit = habit
                                        } label: {
                                            Label("Edit", systemImage: "pencil")
                                        }
                                        .tint(.blue)
                                    }
                            }
                        }
                    }
                    .listRowBackground(Color.clear)
                }
                .scrollContentBackground(.hidden) // varsayılan gri arka planı kaldır
                .listStyle(.plain)
                .navigationTitle(viewModel.animatedTitle)
            }
        }
        .sheet(item: $selectedHabit) { (habit : Habit) in
            // Eğer EditHabitView Binding istiyorsa:
            if let index = habitVM.habitList.firstIndex(where: { $0.id == habit.id }) {
                EditHabitView(habit: $habitVM.habitList[index])
            }
        }
        .onChange(of: userName, {
            viewModel.startTypewriterAnimation(with: userName)
        })
        .onAppear {
            habitVM.loadHabits()
            viewModel.startTypewriterAnimation(with: userName)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.isSheetPresented = true
                } label: {
                    Image(systemName: "gear")
                }
            }

            ToolbarItem(placement: .topBarLeading) {
                Button {
                    navigation.push(.habitList)
                } label: {
                    Image(systemName: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $viewModel.isSheetPresented) {
            SettingsView()
        }
    }
}

#Preview {
    DashboardView()
        .environmentObject(HabitListViewModel())
        .environmentObject(NavigationViewModel())
}
