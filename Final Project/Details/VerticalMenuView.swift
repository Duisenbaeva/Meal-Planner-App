//
//  VerticalMenuView.swift
//  Final Project
//
//  Created by diana on 13.12.2025.
//

import SwiftUI

struct VerticalMenuView: View {
    @Binding var selectedTab: Int
    @Binding var showMenu: Bool
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                List {
                    Button(action: {
                        selectedTab = 0
                        showMenu = false
                    }) {
                        HStack {
                            Image(systemName: "sun.max")
                                .font(.system(size: 24))
                                .foregroundColor(selectedTab == 0 ? .blue : .primary)
                                .frame(width: 40)
                            Text("Today")
                                .font(.system(size: 18))
                                .foregroundColor(selectedTab == 0 ? .blue : .primary)
                            Spacer()
                            if selectedTab == 0 {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                    
                    Button(action: {
                        selectedTab = 1
                        showMenu = false
                    }) {
                        HStack {
                            Image(systemName: "fork.knife.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(selectedTab == 1 ? .blue : .primary)
                                .frame(width: 40)
                            Text("Meal Plan")
                                .font(.system(size: 18))
                                .foregroundColor(selectedTab == 1 ? .blue : .primary)
                            Spacer()
                            if selectedTab == 1 {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                    
                    Button(action: {
                        selectedTab = 2
                        showMenu = false
                    }) {
                        HStack {
                            Image(systemName: "note.text")
                                .font(.system(size: 24))
                                .foregroundColor(selectedTab == 2 ? .blue : .primary)
                                .frame(width: 40)
                            Text("Recipes")
                                .font(.system(size: 18))
                                .foregroundColor(selectedTab == 2 ? .blue : .primary)
                            Spacer()
                            if selectedTab == 2 {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                    
                    Button(action: {
                        selectedTab = 3
                        showMenu = false
                    }) {
                        HStack {
                            Image(systemName: "cart.fill")
                                .font(.system(size: 24))
                                .foregroundColor(selectedTab == 3 ? .blue : .primary)
                                .frame(width: 40)
                            Text("Grocery List")
                                .font(.system(size: 18))
                                .foregroundColor(selectedTab == 3 ? .blue : .primary)
                            Spacer()
                            if selectedTab == 3 {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                }
                .listStyle(InsetGroupedListStyle())
            }
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        showMenu = false
                    }
                }
            }
        }
    }
}
