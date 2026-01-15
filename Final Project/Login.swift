//
//  Login.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//

import SwiftUI

struct Login: View {
    @Binding var showSignUp: Bool
    @State private var emailID: String = ""
    @State private var password: String = ""
    @State private var showForgotPasswordView: Bool = false
    @State private var showResetView: Bool = false
    @State private var askOTP: Bool = false
    @State private var otpText: String = ""
    var body: some View {
        VStack(alignment: .leading, spacing: 15, content: {Spacer(minLength: 0)
            
            Text("Login")
                .font(.largeTitle)
                .fontWeight(.heavy)
           
            
            Text("Please sign in to continue")
                .font(.callout)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .padding(.top, -5)
            VStack(spacing: 25){
                CustomTF(sFIcon: "at", hint: "Email ID", value: $emailID)
                CustomTF(sFIcon: "lock", hint: "Password", isPassword: true, value: $password)
                    .padding(.top, 5)
                Button("Forgot Password?"){
                    showForgotPasswordView.toggle()
                    
                }
                .font(.callout)
                .fontWeight(.medium)
                .tint(.appPurple)
                .hSpacing(.trailing)
                
                
                GradientButton(title: "Login", icon: "arrow.right") {
                    askOTP.toggle()
                    
                }
                .hSpacing(.trailing)
                .disableWithOpacity(emailID.isEmpty || password.isEmpty)
                
            }
            .padding()
            Spacer(minLength: 0)
            
            HStack(spacing:6){
                Text("Don't have an account")
                    .foregroundStyle(.gray)
                Button("SignUp"){
                    showSignUp.toggle()
                }
                .fontWeight(.bold)
                .tint(.appPurple)
            }
            .font(.callout)
            .hSpacing()
        })
        .padding(.vertical, 15)
        .padding(.horizontal, 25)
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showForgotPasswordView, content: {
            if #available(iOS 16, *){
                ForgotPassword(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
                    .presentationCornerRadius(30)
            } else {
                ForgotPassword(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
            }
        })
        .sheet(isPresented: $showResetView, content: {
            if #available(iOS 16, *){
                PasswordResetView(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
                    .presentationCornerRadius(30)
            } else {
                PasswordResetView(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
            }
        })
        .sheet(isPresented: $askOTP, content: {
            if #available(iOS 16, *){
                OTPView(otpText: $otpText)
                    .presentationDetents([.height(300)])
                    .presentationCornerRadius(30)
            } else {
                OTPView(otpText: $otpText)
                    .presentationDetents([.height(300)])
            }
        })
    }
}

#Preview {
    ContentView()
}
