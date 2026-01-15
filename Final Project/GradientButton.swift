//
//  GradientButton.swift
//  Final Project
//
//  Created by diana on 08.12.2025.
//

import SwiftUI

struct GradientButton: View {
    var title: String
    var icon: String
    var onClick: () -> ()
    var body: some View {
        Button(action: onClick, label: {
            HStack(spacing: 15){
                Text(title)
                Image(systemName: icon)
            }
            .fontWeight(.bold)
            .foregroundStyle(.white)
            .padding(.vertical, 12)
            .padding(.horizontal, 35)
            .background(Color.appPurple, in: .capsule)
        })
    }
}

#Preview {
    ContentView()
}
