//
//  RecipeDetailView.swift
//  Final Project
//

import SwiftUI

struct RecipeDetailView: View {
    @Binding var showCircle: Bool
    let recipe: Recipe
    
    @State private var goToCooking = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
              
                Image(recipe.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 260)
                    .clipped()
                
                Text(recipe.title)
                    .font(.system(size: 30, weight: .bold))
                    .padding(.top)
                
                HStack(spacing: 12) {
                    Label("\(recipe.serves)", systemImage: "person.2.fill")
                    Label(recipe.time, systemImage: "clock")
                }
                .font(.system(size: 15))
                .foregroundColor(.gray)
                
                Text("Description")
                    .font(.system(size: 22, weight: .semibold))
                
                Text("Here will be your full recipe instructions, ingredients, steps and notes. You can replace this placeholder text with the actual recipe description.")
                    .font(.system(size: 16))
                    .foregroundColor(.black.opacity(0.75))
                    .lineSpacing(6)
                
                Text("Ingredients")
                    .font(.system(size: 22, weight: .semibold))
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("• 2 cups of flour")
                    Text("• 1 tbsp sugar")
                    Text("• 1 tsp salt")
                    Text("• 3 eggs")
                    Text("• 1 cup milk")
                }
                .font(.system(size: 16))
            
                HStack {
                    Spacer()
                    NavigationLink(destination: CookingStepView(), isActive: $goToCooking) {
                        Button(action: {
                            goToCooking = true
                            
                        }) {
                            Text("Start Cooking")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(width: 150, height: 20)
                                .padding()
                                .background(Color.orange)
                                .cornerRadius(12)
                                
                        }
                    }
                    Spacer()
                }
                .padding(.top, 20)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(recipe.title)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            showCircle = false
        }
    }
}

#Preview {
    NavigationStack { 
        RecipeDetailView(
            showCircle: .constant(false),
            recipe: Recipe(title: "Banana Smoothie", imageName: "img2", serves: 2, time: "5m")
        )
    }
}

