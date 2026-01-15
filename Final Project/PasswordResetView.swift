//
//  PasswordResetView.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//

import SwiftUI


struct PasswordResetView: View {
    @Binding var showResetView: Bool
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(alignment: .leading, spacing: 15, content: {
            Spacer(minLength: 0)
            Button(action: {
                dismiss()
            }, label: {
                Image(systemName: "xmark")
                    .font(.title2)
                    .foregroundStyle(.gray)
            })
            
            Text("Reset Password?")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .padding(.top, 10)
            
            
            VStack(spacing: 25){
                CustomTF(sFIcon: "lock", hint: "Password", value: $password)
                CustomTF(sFIcon: "lock", hint: "Confirm Password", value: $confirmPassword)
                    .padding(.top, 5)
                GradientButton(title: "Send Link", icon: "arrow.right") {
                    
                    
                }
                .hSpacing(.trailing)
                .disableWithOpacity(password.isEmpty || confirmPassword.isEmpty)
                
            }
            .padding()
            Spacer(minLength: 0)
            
        })
        .padding(.vertical, 15)
        .padding(.horizontal, 25)
        .interactiveDismissDisabled()
    }
}

#Preview {
    ContentView()
}

