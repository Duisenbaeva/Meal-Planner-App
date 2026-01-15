//
//  SearchView.swift
//  Final Project
//
//  Created by diana on 12.12.2025.
//

import SwiftUI

struct SearchView: View {
    @State private var search: String = ""
    var body: some View {
        HStack{
            HStack{
                Image(systemName: "magnifyingglass")
                    .padding(.leading)
                
                TextField("Recipes,Ingredients and More", text: $search)
                    .padding()
                    .foregroundStyle(.white)
            }
            .background(Color.white)
            .cornerRadius(12)
            
            Button("Cancel"){
                
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    SearchView()
}
