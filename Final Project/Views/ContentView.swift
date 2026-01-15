//
//  ContentView.swift
//  Final Project
//
//  Created by diana on 03.12.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var showSignUp: Bool = false
    var body: some View {
        NavigationStack{
            Login(showSignUp: $showSignUp)
                .navigationDestination(isPresented: $showSignUp) {
                    SignUp(showSignUp: $showSignUp)
                }
        }
        .overlay{
            if #available(iOS 17, *) {
                CircleView()
                    .animation(.smooth(duration: 0.45, extraBounce: 0), value: showSignUp)
                
            } else {
                CircleView()
                    .animation(.easeInOut(duration: 0.3), value: showSignUp)
            }
            
        }
    }
    @ViewBuilder
    func CircleView() -> some View {
        Circle()
            .fill(.linearGradient(colors: [.appPurple, .appLightPuple, .lightPurple], startPoint: .top, endPoint: .bottom))
            .frame(width: 200, height: 200)
            .offset(x: showSignUp ? 90: -300, y: -90)
            .blur(radius: 15)
            .hSpacing(.trailing)
            .vSpacing(.top)
    }
}

#Preview {
    ContentView()
}
