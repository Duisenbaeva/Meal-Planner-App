//
//  TodayView.swift
//  Final Project
//
//  Created by diana on 13.12.2025.
//

import SwiftUI

struct TodayView: View {
    @Binding var showCircle: Bool
    @State private var selectedCategory = "All"
    @State private var searchText = ""
    @State private var isSearching = false
    
    
    let foodItems: [(recipe: Recipe, category: String, cuisine: String, price: String, hours: String)] = [
       
        (Recipe(title: "Sweety pizza", imageName: "Pizza1", serves: 4, time: "45m"), "Pizza", "American · Italian", "Min - $20", "10:00 - 22:00"),
        (Recipe(title: "Margherita Pizza", imageName: "Pizza2", serves: 3, time: "40m"), "Pizza", "Italian", "Min - $18", "10:00 - 22:00"),
        
        
        (Recipe(title: "Classic Burger", imageName: "Burger1", serves: 4, time: "25m"), "Burger", "American", "Min - $15", "11:00 - 23:00"),
        (Recipe(title: "Sweety burger", imageName: "burger3", serves: 4, time: "30m"), "Burger", "American · Italian", "Min - $20", "10:00 - 22:00"),
        
       
        (Recipe(title: "Pasta House", imageName: "img3", serves: 4, time: "35m"), "Noodle", "Italian · Mediterranean", "Min - $25", "11:00 - 23:00"),
        (Recipe(title: "Asian Noodles", imageName: "Noodle", serves: 3, time: "20m"), "Noodle", "Asian Fusion", "Min - $20", "10:00 - 22:00"),
        
        
        (Recipe(title: "Latte", imageName: "Coffee1", serves: 1, time: "5m"), "Coffee", "Cafe", "Min - $8", "07:00 - 20:00"),
        (Recipe(title: "Cappuccino", imageName: "Coffee2", serves: 1, time: "5m"), "Coffee", "Cafe", "Min - $7", "07:00 - 20:00"),
        
        
        (Recipe(title: "Breakfast Waffles", imageName: "img1", serves: 2, time: "15m"), "All", "American", "Min - $12", "07:00 - 14:00"),
        (Recipe(title: "Garden Salad", imageName: "img2", serves: 2, time: "10m"), "All", "Mediterranean", "Min - $14", "11:00 - 21:00"),
        (Recipe(title: "Grilled Chicken", imageName: "img4", serves: 2, time: "40m"), "All", "American · Grill", "Min - $22", "12:00 - 23:00")
    ]
    
    var filteredItems: [(recipe: Recipe, category: String, cuisine: String, price: String, hours: String)] {
        var items = foodItems
        
       
        if selectedCategory != "All" {
            items = items.filter { $0.category == selectedCategory }
        }
        
        
        if !searchText.isEmpty {
            items = items.filter {
                $0.recipe.title.lowercased().contains(searchText.lowercased()) ||
                $0.cuisine.lowercased().contains(searchText.lowercased())
            }
        }
        
        return items
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
               
                if isSearching {
                    HStack {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("Search for food...", text: $searchText)
                                .autocapitalization(.none)
                        }
                        .padding(.vertical, 12)
                        .padding(.horizontal)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        
                        Button("Cancel") {
                            searchText = ""
                            isSearching = false
                            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        }
                        .foregroundColor(.blue)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    .padding(.bottom, 5)
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        if !isSearching {
                           
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Hello , Diana")
                                    .font(.system(size: 32, weight: .bold))
                                Text("What do you want to eat?")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal)
                            .onTapGesture {
                                isSearching = true
                            }
                           
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 20) {
                                    CategoryImageIcon(imageName: "fork.knife.circle.fill", label: "All", isSystemImage: true, isSelected: selectedCategory == "All")
                                        .onTapGesture {
                                            selectedCategory = "All"
                                        }
                                    CategoryImageIcon(imageName: "Pizza1", label: "Pizza", isSelected: selectedCategory == "Pizza")
                                        .onTapGesture {
                                            selectedCategory = "Pizza"
                                        }
                                    CategoryImageIcon(imageName: "Burger1", label: "Burger", isSelected: selectedCategory == "Burger")
                                        .onTapGesture {
                                            selectedCategory = "Burger"
                                        }
                                    CategoryImageIcon(imageName: "Noodle", label: "Noodle", isSelected: selectedCategory == "Noodle")
                                        .onTapGesture {
                                            selectedCategory = "Noodle"
                                        }
                                    CategoryImageIcon(imageName: "Coffee1", label: "Coffee", isSelected: selectedCategory == "Coffee")
                                        .onTapGesture {
                                            selectedCategory = "Coffee"
                                        }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                       
                        VStack(alignment: .leading, spacing: 15) {
                            Text(searchText.isEmpty ? (selectedCategory == "All" ? "All categories" : selectedCategory) : "Search Results")
                                .font(.system(size: 24, weight: .bold))
                                .padding(.horizontal)
                            
                            if filteredItems.isEmpty {
                                VStack(spacing: 15) {
                                    Image(systemName: "magnifyingglass")
                                        .font(.system(size: 50))
                                        .foregroundColor(.gray)
                                    Text("No results found")
                                        .font(.title3)
                                        .foregroundColor(.gray)
                                    Text("Try searching for something else")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.top, 50)
                            } else {
                                VStack(spacing: 15) {
                                    ForEach(filteredItems, id: \.recipe.id) { item in
                                        NavigationLink(destination: RecipeDetailView(showCircle: $showCircle, recipe: item.recipe)) {
                                            FoodCard(
                                                imageName: item.recipe.imageName,
                                                title: item.recipe.title,
                                                cuisine: item.cuisine,
                                                price: item.price,
                                                time: item.hours,
                                                category: item.category
                                            )
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.top)
                    .padding(.bottom, 20)
                }
                .background(Color(UIColor.systemBackground))
                .onTapGesture {
                    if !isSearching {
                        isSearching = true
                    }
                }
            }
        }
    }
}


struct CategoryImageIcon: View {
    let imageName: String
    let label: String
    var isSystemImage: Bool = false
    var isSelected: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(isSelected ? Color.orange : Color.gray.opacity(0.1))
                    .frame(width: 70, height: 70)
                
                if isSystemImage {
                    Image(systemName: imageName)
                        .font(.system(size: 30))
                        .foregroundColor(isSelected ? .white : .gray)
                } else {
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                        .clipShape(Circle())
                }
            }
            
            Text(label)
                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .primary : .gray)
        }
    }
}
