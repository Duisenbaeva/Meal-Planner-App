//
//  HomeView.swift
//  Final Project
//

import SwiftUI

struct HomeView: View {
    @State private var selectedTab = 0
    @Binding var showCircle: Bool
    @State private var showSettings = false
    @State private var showMenu = false
    
    var body: some View {
        VStack(spacing: 0) {
            
            if selectedTab == 0 {
                HStack {
                    Button(action: {
                        showSettings = true
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        Text("Search...")
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                    
                    Spacer()
                    
                    Button(action: {
                        showMenu = true
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                .padding(.bottom, 10)
            }

            TabView(selection: $selectedTab) {
                TodayView(showCircle: $showCircle)
                    .tag(0)
                    .tabItem {
                        Image(systemName: "sun.max")
                        Text("Today")
                    }

                MealPlanView()
                    .tag(1)
                    .tabItem {
                        Image(systemName: "fork.knife.circle.fill")
                        Text("Meal Plan")
                    }

                RecipeView(showCircle: $showCircle)
                    .tag(2)
                    .tabItem {
                        Image(systemName: "note.text")
                        Text("Recipes")
                    }

                GroceryListView()
                    .tag(3)
                    .tabItem {
                        Image(systemName: "cart.fill")
                        Text("Grocery List")
                    }
            }
        }
        .edgesIgnoringSafeArea(.bottom)
        .onAppear {
            showCircle = false
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .sheet(isPresented: $showMenu) {
            VerticalMenuView(selectedTab: $selectedTab, showMenu: $showMenu)
        }
    }
}

#Preview {
    HomeView(showCircle: .constant(false))
}







struct CategoryIcon: View {
    let icon: String
    let label: String
    var isEmoji: Bool = false
    var isSelected: Bool = false
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(isSelected ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                    .frame(width: 60, height: 60)
                
                if isEmoji {
                    Text(icon)
                        .font(.system(size: 28))
                } else {
                    Image(systemName: icon)
                        .font(.system(size: 28))
                        .foregroundColor(isSelected ? .blue : .primary)
                }
            }
            
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(isSelected ? .blue : .gray)
                .fontWeight(isSelected ? .semibold : .regular)
        }
    }
}

struct FoodCard: View {
    let imageName: String
    let title: String
    let cuisine: String
    let price: String
    let time: String
    let category: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 180)
                .clipped()
            
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(title)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Text(price)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                }
                
                HStack {
                    Text(cuisine)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 12))
                        Text(time)
                            .font(.system(size: 14))
                    }
                    .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white)
        }
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

func progressCircle(percent: Int, label: String, color: Color) -> some View {
    VStack(spacing: 5) {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: 8)

            Circle()
                .trim(from: 0, to: CGFloat(percent) / 100)
                .stroke(color, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .frame(width: 50, height: 50)

        Text("\(percent)%")
            .font(.caption)

        Text(label)
            .font(.caption2)
            .foregroundColor(.gray)
    }
}
