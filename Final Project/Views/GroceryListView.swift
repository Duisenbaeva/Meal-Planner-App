import SwiftUI

struct GroceryListView: View {
    
    @State private var groceryItems: [GroceryItem] = [
        GroceryItem(name: "Milk", imageName: "milk", category: .dairy),
        GroceryItem(name: "Eggs", imageName: "eggs", category: .dairy),
        GroceryItem(name: "Bread", imageName: "bread", category: .bakery),
        GroceryItem(name: "Apples", imageName: "apples", category: .fruits)
    ]
    
    @State private var newItem: String = ""
    @State private var selectedCategory: GroceryCategory = .fruits
    @Namespace private var animation
    
    var completedCount: Int {
        groceryItems.filter { $0.isChecked }.count
    }
    
    var totalCount: Int {
        groceryItems.count
    }
    
    var groupedItems: [GroceryCategory: [GroceryItem]] {
        Dictionary(grouping: groceryItems) { $0.category }
    }
    
    var body: some View {
        ZStack {
            
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
               
                VStack(spacing: 24) {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("My List")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.black)
                            
                            Text("\(totalCount - completedCount) items remaining")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        
                        ZStack {
                            Circle()
                                .stroke(Color.gray.opacity(0.1), lineWidth: 4)
                                .frame(width: 60, height: 60)
                            
                            Circle()
                                .trim(from: 0, to: totalCount > 0 ? CGFloat(completedCount) / CGFloat(totalCount) : 0)
                                .stroke(Color.orange, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                                .frame(width: 60, height: 60)
                                .rotationEffect(.degrees(-90))
                                .animation(.easeInOut, value: completedCount)
                            
                            Text("\(completedCount)")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.black)
                        }
                    }
                    
                   
                    HStack(spacing: 12) {
                        TextField("Add item", text: $newItem)
                            .font(.system(size: 16))
                            .padding(.leading, 16)
                            .onSubmit {
                                addItem()
                            }
                        
                        Menu {
                            ForEach(GroceryCategory.allCases, id: \.self) { category in
                                Button {
                                    selectedCategory = category
                                } label: {
                                    Text(category.rawValue)
                                }
                            }
                        } label: {
                            HStack(spacing: 6) {
                                Text(selectedCategory.rawValue)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.gray)
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        Button(action: addItem) {
                            Image(systemName: "plus")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 36, height: 36)
                                .background(Circle().fill(Color.orange))
                        }
                        .padding(.trailing, 4)
                    }
                    .frame(height: 52)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(hex: "F5F5F5"))
                    )
                }
                .padding(.horizontal, 24)
                .padding(.top, 60)
                .padding(.bottom, 24)
                
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        ForEach(GroceryCategory.allCases, id: \.self) { category in
                            if let items = groupedItems[category], !items.isEmpty {
                                CategorySection(
                                    category: category,
                                    items: binding(for: category),
                                    onDelete: deleteItem
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
        }
    }
    
    private func addItem() {
        guard !newItem.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let imageName = newItem.lowercased().replacingOccurrences(of: " ", with: "-")
        
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            groceryItems.insert(GroceryItem(name: newItem, imageName: imageName, category: selectedCategory), at: 0)
        }
        newItem = ""
    }
    
    private func deleteItem(item: GroceryItem) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            groceryItems.removeAll { $0.id == item.id }
        }
    }
    
    private func binding(for category: GroceryCategory) -> Binding<[GroceryItem]> {
        Binding(
            get: { groceryItems.filter { $0.category == category } },
            set: { newItems in
                groceryItems.removeAll { $0.category == category }
                groceryItems.append(contentsOf: newItems)
            }
        )
    }
}

struct CategorySection: View {
    let category: GroceryCategory
    @Binding var items: [GroceryItem]
    let onDelete: (GroceryItem) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
           
            HStack {
                Text(category.rawValue)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.gray)
                    .textCase(.uppercase)
                    .tracking(0.5)
                
                Spacer()
            }
           
            VStack(spacing: 8) {
                ForEach($items) { $item in
                    PhotoGroceryRow(item: $item, category: category, onDelete: {
                        onDelete(item)
                    })
                }
            }
        }
    }
}

struct PhotoGroceryRow: View {
    @Binding var item: GroceryItem
    let category: GroceryCategory
    let onDelete: () -> Void
    @State private var showDelete = false
    
    var body: some View {
        HStack(spacing: 14) {
            
            Button {
                withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
                    item.isChecked.toggle()
                }
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(item.isChecked ? Color.orange : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(item.isChecked ? Color.orange : Color.clear)
                        )
                    
                    if item.isChecked {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
            }
            
          
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(hex: "F8F8F8"))
                    .frame(width: 50, height: 50)
                
                Image(item.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .opacity(item.isChecked ? 0.3 : 1.0)
            }
            
            // Text
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(item.isChecked ? .gray : .black)
                    .strikethrough(item.isChecked, color: .gray)
                
                Text(category.rawValue)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Delete button
            Button(action: onDelete) {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.gray)
                    .frame(width: 28, height: 28)
                    .background(
                        Circle()
                            .fill(Color(hex: "F5F5F5"))
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.03), radius: 8, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.gray.opacity(0.08), lineWidth: 1)
        )
    }
}

enum GroceryCategory: String, CaseIterable {
    case fruits = "Fruits"
    case vegetables = "Vegetables"
    case dairy = "Dairy"
    case bakery = "Bakery"
    case meat = "Meat"
    case snacks = "Snacks"
    
    var color: Color {
        switch self {
        case .fruits: return Color(hex: "FF6B6B")
        case .vegetables: return Color(hex: "4ECDC4")
        case .dairy: return Color(hex: "95E1D3")
        case .bakery: return Color(hex: "F38181")
        case .meat: return Color(hex: "AA96DA")
        case .snacks: return Color(hex: "FCBAD3")
        }
    }
}

struct GroceryItem: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let imageName: String
    let category: GroceryCategory
    var isChecked: Bool = false
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    GroceryListView()
}
