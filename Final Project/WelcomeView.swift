//
//  WelcomeView.swift
//  Final Project
//
//  Created by diana on 03.12.2025.
//

import SwiftUI

struct WelcomeView: View {
    @State private var isActive = false
    var body: some View {
        if isActive {
           
        } else {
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
                
                // Welcome Text
                VStack {
                    Text("Welcome to Meal Planner")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    Text("Plan your meals, stay healthy!")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            .onAppear {
                // Automatically go to login after 5 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
}
