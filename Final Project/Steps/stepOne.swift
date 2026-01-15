//
//  StepOne.swift
//  Final Project
//
//  Created by diana on 09.12.2025.
//

import SwiftUI

struct StepOne: View {
    @State private var currentIndex = 0
    @State private var goToStepTwo: Bool = false
    @Binding var showCircle: Bool
    
    var slides: [String] = ["img1", "img2", "img3", "img4", "img5", "img6"]
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack(alignment: .bottom) {
                Image(slides[currentIndex])
                    .resizable()
                    .scaledToFill()
                    .frame(width: 370, height: 180)
                    .clipped()
                    .cornerRadius(15)
                    .padding(.top, 40)
                
                HStack(spacing: 6) {
                    ForEach(0..<slides.count, id: \.self) { index in
                        Circle()
                            .fill(self.currentIndex == index ? Color.black : Color.white)
                            .frame(width: 8, height: 8)
                    }
                }
                .padding(.bottom, 6)
            }
            
            Spacer().frame(height: 90)
            
            VStack(spacing: 30) {
                Text("Enjoy your lunch time")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                Text("Just relax and not overthink what to eat. This is on our side with our personalized meal plans prepared and adapted to your needs.")
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                    .padding(.horizontal, 20)
            }
            
            Spacer().frame(height: 90)
            
            GradientButton(title: "Next", icon: "arrow.right") {
                goToStepTwo = true
            }
            .hSpacing(.trailing)
            
            NavigationLink(destination: StepTwo(showCircle: $showCircle), isActive: $goToStepTwo) {
                EmptyView()
            }
        }
        .onAppear {
            Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { _ in
                withAnimation {
                    currentIndex = (currentIndex + 1) % slides.count
                }
            }
        }
        .onAppear {
            showCircle = true
        }
    }
}


#Preview {
    StepOne(showCircle: .constant(true))
}

