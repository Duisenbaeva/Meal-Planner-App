//
//  CookingStepView.swift
//  Final Project
//

import SwiftUI
import AVKit

struct CookingStepView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var goToHome = false
    @State private var currentStep = 1
    
    
    let steps: [(stepNumber: Int, ingredients: [(String, String)], instruction: String)] = [
        (1, [("Chicken breast", "200 g"), ("Olive oil", "2 tbsp")], "Season the chicken with salt and pepper. Heat olive oil in a pan over medium heat."),
        (2, [("Garlic", "3 cloves"), ("Onion", "1 medium")], "Chop the garlic and onion finely. Add them to the pan and sauté until fragrant and golden."),
        (3, [("Tomatoes", "3 large"), ("Herbs", "1 tsp")], "Add chopped tomatoes and herbs to the pan. Cook for 5-7 minutes until the sauce thickens."),
        (4, [("Bacon", "50 g"), ("Soy sauce", "200 ml")], "Heat oil in a pan, cook the bacon until golden brown, then add soy sauce and simmer gently.")
    ]
    
    var currentStepData: (stepNumber: Int, ingredients: [(String, String)], instruction: String) {
        steps[currentStep - 1]
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            
            VideoPlayer(player: AVPlayer(url: Bundle.main.url(forResource: "ramen", withExtension: "mp4")!))
                .frame(height: 320)
                .cornerRadius(12)
                .clipped()
            
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Step \(currentStep)")
                    .font(.system(size: 24, weight: .bold))
                
                HStack(spacing: 12) {
                    ForEach(1...4, id: \.self) { step in
                        stepCircle("\(step)", active: currentStep == step)
                            .onTapGesture {
                                withAnimation {
                                    currentStep = step
                                }
                            }
                    }
                }
                
                Divider()
                
              
                ForEach(currentStepData.ingredients, id: \.0) { ingredient in
                    ingredientRow(ingredient.0, ingredient.1)
                }
                
                Divider()
                
                
                Text(currentStepData.instruction)
                    .foregroundColor(.gray)
                    .lineSpacing(6)
                
                Spacer()
                
                
                HStack(spacing: 12) {
                    Button(action: {
                        if currentStep > 1 {
                            withAnimation {
                                currentStep -= 1
                            }
                        } else {
                            
                            presentationMode.wrappedValue.dismiss()
                        }
                    }) {
                        Text(currentStep > 1 ? "Previous Step" : "Back to Recipe")
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(14)
                    }
                    
                    Button(action: {
                        if currentStep < 4 {
                            withAnimation {
                                currentStep += 1
                            }
                        } else {
                            
                            goToHome = true
                        }
                    }) {
                        Text(currentStep < 4 ? "Next Step" : "Finish cook ✓")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(14)
                    }
                }
            }
            .padding()
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarBackButtonHidden(true)
        .background(
            NavigationLink(destination: HomeView(showCircle: .constant(false)), isActive: $goToHome) {
                EmptyView()
            }
            .hidden()
        )
    }
    
    
    func stepCircle(_ text: String, active: Bool = false) -> some View {
        Text(text)
            .fontWeight(.bold)
            .frame(width: 32, height: 32)
            .background(active ? Color.orange : Color.clear)
            .foregroundColor(active ? .white : .black)
            .overlay(Circle().stroke(Color.gray.opacity(0.4)))
            .clipShape(Circle())
    }
    
    
    func ingredientRow(_ name: String, _ value: String) -> some View {
        HStack {
            Text(name)
            Spacer()
            Text(value)
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    NavigationStack {
        CookingStepView()
    }
}
