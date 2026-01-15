//
//  StepThree.swift
//  Final Project
//
//  Created by diana on 09.12.2025.
//

import SwiftUI

struct stepThree: View {
    @State private var selectedAllergies: Set<String> = []
    @State private var goToStepTwo: Bool = false
    @State private var goToStepFour: Bool = false
    @State private var skip: Bool = false
    
    @Binding var showCircle: Bool   
    
    var body: some View {
        VStack(alignment: .leading, spacing: 25) {
            
            HStack {
                Spacer()
                
                Button("Skip") {
                    skip = true
                }
                
                NavigationLink(destination: HomeView(showCircle: $showCircle), isActive: $skip) {
                    EmptyView()
                }
                .foregroundColor(.blue)
                .font(.title3)
                .padding(.top)
                .padding(.trailing,40)
            }
            
            Text("Do you follow any of\nthese diets?")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("To offer you the best tailored diet experience we need to know more information about you.")
                .foregroundColor(.gray)
                .font(.body)
                .padding(.bottom, 10)
            
            VStack(spacing: 15) {
                
                HStack(spacing: 15) {
                    chip("Gluten")
                    chip("Vegan")
                    chip("Egg")
                }
                
                HStack(spacing: 15) {
                    chip("None")
                    chip("Vegetarian")
                }
                
                HStack(spacing: 15) {
                    chip("Atkins")
                    chip("Intermittent Fasting")
                }
            }
            .padding(.leading, 40)
            
            Spacer()
            
            HStack(spacing: 40) {
                
                Button(action: {
                    goToStepTwo = true
                }) {
                    Text("Previous")
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .frame(width: 100, height: 20)
                        .padding()
                        .background(Color.gray.opacity(0.15))
                        .cornerRadius(12)
                }
                
                NavigationLink(destination: StepTwo(showCircle: $showCircle), isActive: $goToStepTwo) {
                    EmptyView()
                }
                
                
                Button(action: {
                    goToStepFour = true
                }) {
                    Text("Next")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(width: 100, height: 20)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(12)
                }
                
                NavigationLink(destination: StepFour(showCircle: $showCircle), isActive: $goToStepFour) {
                    EmptyView()
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
            
        }
        .padding(.top)
        .padding(.trailing)
        .padding(.bottom)
        .padding(.leading,50)
    }
    
    @ViewBuilder
    func chip(_ text: String) -> some View {
        let isSelected = selectedAllergies.contains(text)
        
        Button {
            if isSelected {
                selectedAllergies.remove(text)
            } else {
                selectedAllergies.insert(text)
            }
        } label: {
            Text(text)
                .font(.body)
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .background(isSelected ? Color.orange : Color.white)
                .foregroundColor(isSelected ? .white : .black)
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(Color.black.opacity(0.3))
                )
                .cornerRadius(22)
        }
        .onAppear {
            showCircle = true
        }
    }
}

#Preview {
    stepThree(showCircle: .constant(true))
}

