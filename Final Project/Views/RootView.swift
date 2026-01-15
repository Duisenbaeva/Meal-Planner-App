//
//  RootView.swift
//  Final Project
//
//  Created by diana on 09.12.2025.
//
import SwiftUI

struct RootView: View {
    @State private var showWelcome = true
    
    var body: some View {
        if showWelcome {
            SplashView(showSplash: $showWelcome)
        } else {
            ContentView()
        }
    }
}

struct SplashView: View { 
    @Binding var showSplash: Bool
    
    var body: some View {
        ZStack {
            Image("background2")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.clear,
                    Color.purple.opacity(0.3),
                    Color.purple.opacity(0.7),
                    Color.purple.opacity(1.0)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            Circle()
                .fill(Color.purple.opacity(0.45))
                .blur(radius: 60)
                .frame(width: 450, height: 450)
                .offset(y: 150)
                .ignoresSafeArea()
            
            
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                withAnimation(.easeInOut) {
                    showSplash = false
                }
            }
        }
    }
}

#Preview {
    RootView()
}

