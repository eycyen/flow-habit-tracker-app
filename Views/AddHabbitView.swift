//
//  AddHabbitView.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 8.10.2025.
//

import SwiftUI

struct AddHabbitView: View {
    
    @State private var habitName: String = ""
    
    @EnvironmentObject var habitVM: HabitListViewModel
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 24) {
            TextField("Enter your habit name...", text: $habitName)
                .padding()
                .background(
                    Color.gray,
                    in: RoundedRectangle(cornerRadius: 25)
                )
            Button("Save") {
                habitVM.addHabit(title: habitName)
                dismiss()
            }
        }
        .padding()
    }
}

#Preview {
    AddHabbitView()
        .environmentObject(HabitListViewModel())
}
