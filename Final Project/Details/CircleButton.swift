//
//  CircleButton.swift
//  Final Project
//
//  Created by diana on 10.12.2025.
//

import SwiftUI

struct CircleButton: View {
    var isVisible: Bool
    
    var body: some View {
        Circle()
            .fill(.linearGradient(
                colors: [.yellow, .orange, .red],
                startPoint: .top,
                endPoint: .bottom
            ))
            .frame(width: 200, height: 200)
            .offset(x: isVisible ? -300 : 300, y: -90)
            .blur(radius: 15)
            .hSpacing(.trailing)
            .vSpacing(.top)
    }
}

#Preview {
    CircleButton(isVisible: true)
}

