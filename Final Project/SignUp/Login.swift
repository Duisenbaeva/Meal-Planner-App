//
//  Login.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//
import SwiftUI

struct Login: View {
    @Binding var showSignUp: Bool
    @Binding var showCircle: Bool
    
    @State private var emailID: String = ""
    @State private var password: String = ""
    @State private var showForgotPasswordView: Bool = false
    @State private var showResetView: Bool = false
    @State private var goToStepOne: Bool = false
    @State private var showValidationError: Bool = false
    @State private var validationMessage: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15, content: {
            
            Spacer(minLength: 0)
            
            Text("Login")
                .font(.largeTitle)
                .fontWeight(.heavy)
           
            Text("Please sign in to continue")
                .font(.callout)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .padding(.top, -5)
            
            VStack(spacing: 25) {
                CustomTF(sFIcon: "at", hint: "Email ID", value: $emailID)
                
                
                if showValidationError && !validationMessage.isEmpty {
                    Text(validationMessage)
                        .font(.caption)
                        .foregroundColor(.red)
                        .hSpacing(.leading)
                        .padding(.top, -15)
                }
                
                CustomTF(sFIcon: "lock", hint: "Password", isPassword: true, value: $password)
                    .padding(.top, 5)
                
                Button("Forgot Password?") {
                    showForgotPasswordView.toggle()
                }
                .font(.callout)
                .fontWeight(.medium)
                .tint(.orange)
                .hSpacing(.trailing)
                
                GradientButton(title: "Login", icon: "arrow.right") {
                    attemptLogin()
                }
                .hSpacing(.trailing)
                .disableWithOpacity(emailID.isEmpty || password.isEmpty)
                
                
                NavigationLink(destination: StepOne(showCircle: $showCircle), isActive: $goToStepOne) {
                    EmptyView()
                }
            }
            .padding()
            
            Spacer(minLength: 0)
            
            HStack(spacing: 6) {
                Text("Don't have an account")
                    .foregroundStyle(.gray)
                
                Button("SignUp") {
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
        
        
        .sheet(isPresented: $showForgotPasswordView) {
            if #available(iOS 16, *) {
                ForgotPassword(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
                    .presentationCornerRadius(30)
            } else {
                ForgotPassword(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
            }
        }
        .sheet(isPresented: $showResetView) {
            if #available(iOS 16, *) {
                PasswordResetView(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
                    .presentationCornerRadius(30)
            } else {
                PasswordResetView(showResetView: $showResetView)
                    .presentationDetents([.height(300)])
            }
        }
        .onAppear {
            showCircle = true
        }
    }
    
    
    
    private func isValidEmail(_ email: String) -> Bool {
        
        guard email.contains("@") else {
            return false
        }
        
        
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func validatePassword(_ password: String) -> Bool {
        
        return password.count >= 6
    }
    
    private func attemptLogin() {
        showValidationError = false
        validationMessage = ""
        
        
        if !isValidEmail(emailID) {
            showValidationError = true
            if !emailID.contains("@") {
                validationMessage = "Email must contain @"
            } else {
                validationMessage = "Please enter a valid email address"
            }
            return
        }
        
       
        if !validatePassword(password) {
            showValidationError = true
            validationMessage = "Password must be at least 6 characters"
            return
        }
        
        
        goToStepOne = true
    }
}

#Preview {
    ContentView()
}
