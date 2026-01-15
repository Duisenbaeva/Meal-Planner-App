//
//  StepTwo.swift
//  Final Project
//
//  Created by diana on 09.12.2025.
//

import SwiftUI

struct StepTwo: View {
    
    @State private var selectedAllergies: Set<String> = []
    @State private var goToStepOne: Bool = false
    @State private var goToStepThree: Bool = false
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
            
            Text("Any ingredient\nallergies?")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("To offer you the best tailored diet experience we need to know more information about you.")
                .foregroundColor(.gray)
                .font(.body)
                .padding(.bottom, 10)
            
            VStack(spacing: 15) {
                
                HStack(spacing: 15) {
                    chip("Gluten")
                    chip("Diary")
                    chip("Egg")
                }
                
                HStack(spacing: 15) {
                    chip("Soy")
                    chip("Peanut")
                    chip("Wheat")
                }
                
                HStack(spacing: 15) {
                    chip("Milk")
                    chip("Fish")
                }
            }
            .padding(.leading, 40)
            
            Spacer()
            
            HStack(spacing: 40) {
                
                Button(action: {
                    goToStepOne = true
                }) {
                    Text("Previous")
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .frame(width: 100, height: 20)
                        .padding()
                        .background(Color.gray.opacity(0.15))
                        .cornerRadius(12)
                }
                
                NavigationLink(destination: StepOne(showCircle: $showCircle), isActive: $goToStepOne) {
                    EmptyView()
                }
                
               
                Button(action: {
                    goToStepThree = true
                }) {
                    Text("Next")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(width: 100, height: 20)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(12)
                }
                
                NavigationLink(destination: stepThree(showCircle: $showCircle), isActive: $goToStepThree) {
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
    StepTwo(showCircle: .constant(true)) 
}

