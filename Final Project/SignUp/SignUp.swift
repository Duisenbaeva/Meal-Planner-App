//
//  SignUp.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//

import SwiftUI

struct SignUp: View {
    @Binding var showSignUp: Bool
    @State private var emailID: String = ""
    @State private var fullName: String = ""
    @State private var password: String = ""
    @State private var goToStepOne: Bool = false
    @Binding var showCircle: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 15, content: {
            
            Spacer(minLength: 0)
            
            Text("SignUp")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .padding(.top, 10)
            
            Text("Please sign up to continue")
                .font(.callout)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .padding(.top, -5)
            
            VStack(spacing: 25) {
                
                CustomTF(sFIcon: "at", hint: "Email ID", value: $emailID)
                CustomTF(sFIcon: "person", hint: "Full Name", value: $fullName)
                
                CustomTF(sFIcon: "lock", hint: "Password", isPassword: true, value: $password)
                    .padding(.top, 5)
                
               
                GradientButton(title: "Continue", icon: "arrow.right") {
                    goToStepOne = true
                }
                .hSpacing(.trailing)
                .disableWithOpacity(emailID.isEmpty || password.isEmpty || fullName.isEmpty)
                
                
                NavigationLink("", destination: StepOne(showCircle: $showCircle), isActive: $goToStepOne)
                    .hidden()
            }
            .padding()
            
            Spacer(minLength: 0)
            
            HStack(spacing: 6) {
                Text("Already have an account?")
                    .foregroundStyle(.gray)
                
                Button("Login") {
                    showSignUp.toggle()
                }
                .fontWeight(.bold)
                .tint(.orange)
            }
            .font(.callout)
            .hSpacing()
        })
        .padding(.vertical, 15)
        .padding(.horizontal, 25)
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    ContentView()
}

