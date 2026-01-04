//
//  DashboardViewModel.swift
//  FlowHabitApp
//
//  Created by Ahmet Hasan Canbolat on 8.10.2025.
//

import SwiftUI
import Combine

class DashboardViewModel: ObservableObject {
    @Published var animatedTitle: String = ""
    @Published var isSheetPresented: Bool = false
    
    private var currentIndex: Int = 0
    private var animationTimer: Timer?
    private var fullTitleText: String = ""
    
    func startTypewriterAnimation(with userName: String) {
        fullTitleText = "Welcome \(userName)! 🌱"
        animatedTitle = ""
        currentIndex = 0
        
        animationTimer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            
            if self.currentIndex < self.fullTitleText.count {
                let index = self.fullTitleText.index(self.fullTitleText.startIndex, offsetBy: self.currentIndex)
                self.animatedTitle += String(self.fullTitleText[index])
                self.currentIndex += 1
            } else {
                timer.invalidate()
                self.animationTimer = nil
            }
        }
    }
    
    func stopAnimation() {
        animationTimer?.invalidate()
        animationTimer = nil
    }
    
    deinit {
        stopAnimation()
    }
}
