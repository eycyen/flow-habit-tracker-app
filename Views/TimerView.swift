//
//  TimerView.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 10.10.2025.
//

import SwiftUI

struct TimerView: View {
    @Binding var habit: Habit
    @State private var remainingSeconds: Int = 0
    @State private var totalSeconds: Int = 0
    @State private var timerRunning = false
    @State private var timer: Timer?
    @Environment(\.dismiss) private var dismiss
    
    var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return Double(remainingSeconds) / Double(totalSeconds)
    }

    var body: some View {
        VStack(spacing: 30) {
            Text(habit.title)
                .font(.largeTitle)
                .bold()
                .padding(.top)
            
            ZStack {
                // Arka plan dairesi
                Circle()
                    .stroke(lineWidth: 20)
                    .opacity(0.3)
                    .foregroundColor(.blue)
                
                // Azalan daire
                Circle()
                    .trim(from: 0.0, to: progress)
                    .stroke(style: StrokeStyle(lineWidth: 20, lineCap: .round, lineJoin: .round))
                    .foregroundColor(.blue)
                    .rotationEffect(Angle(degrees: -90))
                    .animation(.linear(duration: 0.1), value: progress)
                
                // Timer metni
                Text(timeString(from: remainingSeconds))
                    .font(.system(size: 50, weight: .bold))
                    .padding(.vertical, 20)
            }
            .frame(width: 300, height: 300)
            .padding()
            
            HStack {
                Button(action: startOrPause) {
                    Text(timerRunning ? "Pause" : "Start")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(timerRunning ? Color.orange : Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                
                Button(action: resetTimer) {
                    Text("Reset")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal)
            
            Button(action: {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    habit.isDoneToday = true
                    habit.progress[Calendar.current.startOfDay(for: Date())] = true
                }
                dismiss()
            }, label: {
                Text("Complete done for today.")
            })
            
            Spacer()
        }
        .onAppear {
            totalSeconds = (habit.hours * 3600) + (habit.minutes * 60)
            remainingSeconds = totalSeconds
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    func startOrPause() {
        if timerRunning {
            timer?.invalidate()
            timerRunning = false
        } else {
            timerRunning = true
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                if remainingSeconds > 0 {
                    remainingSeconds -= 1
                } else {
                    timer?.invalidate()
                    timerRunning = false
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                        habit.isDoneToday = true
                        habit.progress[Calendar.current.startOfDay(for: Date())] = true
                    }
                    dismiss()
                }
            }
        }
    }
    
    func resetTimer() {
        timer?.invalidate()
        remainingSeconds = totalSeconds
        timerRunning = false
    }
    
    func timeString(from seconds: Int) -> String {
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        return String(format: "%02d:%02d:%02d", h, m, s)
    }
}
