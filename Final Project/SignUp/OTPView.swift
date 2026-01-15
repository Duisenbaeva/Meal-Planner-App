//
//  OTPView.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//

import SwiftUI
struct OTPView: View {
    @Binding var otpText: String
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(alignment: .leading, spacing: 15, content: {
            Spacer(minLength: 0)
            Button(action: {
                dismiss()
            }, label: {
                Image(systemName: "arrow.left")
                    .font(.title2)
                    .foregroundStyle(.gray)
            })
            
            Text("Enter OTP")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .padding(.top, 10)
            
            Text("An 6 digit code has been sent to your Email ID.")
                .font(.callout)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
                .padding(.top, -5)
            VStack(spacing: 25){
                
               
                
                GradientButton(title: "Send Link", icon: "arrow.right") {
                    
                    
                }
                .hSpacing(.trailing)
                .disableWithOpacity(otpText.isEmpty)
                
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

