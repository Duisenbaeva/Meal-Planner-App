//
//  StepFour.swift
//  Final Project
//
//  Created by diana on 09.12.2025.
//

import SwiftUI

struct StepFour: View {

    @Environment(\.presentationMode) var presentationMode
    @State private var goToHome: Bool = false
    @Binding var showCircle: Bool

    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 25) {

              
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title3)
                            .foregroundColor(.black)
                    }

                    Spacer()

                    Button("Skip") {
                        goToHome = true
                    }
                    .foregroundColor(Color.blue)
                    .font(.system(size: 18, weight: .semibold))
                }
                .padding(.horizontal)
                .padding(.top, 10)

                
                Text("Do you want to turn\non notifications?")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(Color.black)
                    .padding(.horizontal)

               
                HStack(alignment: .top) {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 20, height: 20)

                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("Notification Title")
                                .font(.system(size: 16, weight: .semibold))

                            Spacer()

                            Text("now")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }

                        Text("Notification text would be placed right here.\nThis is where notification text would be placed.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .shadow(radius: 1)
                .padding(.horizontal)

               
                VStack(alignment: .leading, spacing: 28) {
                    featureRow(text: "New daily meal reminders")
                    divider

                    featureRow(text: "Motivational messages")
                    divider

                    featureRow(text: "Personalized guideline")
                    divider
                }
                .padding(.horizontal, 30)
                .padding(.top, 10)

                Spacer()

                
                Button(action: {
                    goToHome = true
                }) {
                    Text("Enable")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(20)
                }

                NavigationLink(destination: HomeView(showCircle: $showCircle), isActive: $goToHome) {
                    EmptyView()
                }
                .padding(.horizontal)
                .padding(.bottom, 25)
            }
        }
    }

    
    func featureRow(text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "checkmark")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.black)

            Text(text)
                .font(.system(size: 18))
                .foregroundColor(.black)
        }
    }
    

    var divider: some View {
        Rectangle()
            .frame(height: 1)
            .foregroundColor(Color.gray.opacity(0.3))
            .onAppear {
                showCircle = true
            }
            
    }
        
}

#Preview {
    StepFour(showCircle: .constant(true))   
}

