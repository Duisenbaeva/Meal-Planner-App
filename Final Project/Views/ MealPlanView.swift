//
//  MealPlanView.swift
//  Final Project
//

import SwiftUI

struct MealPlanView: View {
    @State private var weekMeals: [String: [Meal]] = MealPlanStorage.loadMeals()
    @State private var selectedDay: String = "Monday"
    @State private var showAddMeal: Bool = false
    @State private var selectedMealType: MealType = .breakfast
    
    let daysOfWeek = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    let dayShortNames = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "calendar")
                            .font(.system(size: 20))
                        Text("THIS WEEK")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.gray)
                        Image(systemName: "chevron.down")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    
                    
                    HStack(spacing: 0) {
                        ForEach(Array(daysOfWeek.enumerated()), id: \.offset) { index, day in
                            VStack(spacing: 8) {
                                Text(dayShortNames[index])
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.gray)
                                
                                ZStack {
                                    if selectedDay == day {
                                        Circle()
                                            .fill(Color.teal)
                                            .frame(width: 44, height: 44)
                                        
                                        Text("\(getDayNumber(for: index))")
                                            .font(.system(size: 18, weight: .bold))
                                            .foregroundColor(.white)
                                    } else {
                                        Text("\(getDayNumber(for: index))")
                                            .font(.system(size: 18, weight: .medium))
                                            .foregroundColor(.gray)
                                    }
                                }
                                .frame(width: 44, height: 44)
                                .onTapGesture {
                                    withAnimation {
                                        selectedDay = day
                                    }
                                }
                                
                                if !(weekMeals[day]?.isEmpty ?? true) {
                                    Circle()
                                        .fill(Color.orange)
                                        .frame(width: 6, height: 6)
                                } else {
                                    Circle()
                                        .fill(Color.clear)
                                        .frame(width: 6, height: 6)
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 12)
                }
                .padding(.top, 20)
                .padding(.bottom, 20)
                .background(Color(UIColor.systemBackground))
                
                Divider()
                
                ScrollView {
                    VStack(spacing: 0) {
                        
                        MealTypeSection(
                            type: .breakfast,
                            meals: getMeals(for: .breakfast),
                            onAdd: {
                                selectedMealType = .breakfast
                                showAddMeal = true
                            },
                            onDelete: deleteMeal
                        )
                        
                        
                        MealTypeSection(
                            type: .lunch,
                            meals: getMeals(for: .lunch),
                            onAdd: {
                                selectedMealType = .lunch
                                showAddMeal = true
                            },
                            onDelete: deleteMeal
                        )
                        
                        
                        MealTypeSection(
                            type: .dinner,
                            meals: getMeals(for: .dinner),
                            onAdd: {
                                selectedMealType = .dinner
                                showAddMeal = true
                            },
                            onDelete: deleteMeal
                        )
                        
                        
                        Button(action: {
                            
                        }) {
                            Text("Create Shopping List")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 18)
                                .background(Color.orange)
                                .cornerRadius(12)
                        }
                        .padding(20)
                    }
                }
                .background(Color(UIColor.systemGroupedBackground))
            }
            .background(Color(UIColor.systemGroupedBackground))
            .sheet(isPresented: $showAddMeal) {
                AddMealView(day: selectedDay, mealType: selectedMealType, weekMeals: $weekMeals)
            }
        }
    }
    
    private func getDayNumber(for index: Int) -> Int {
        return 15 + index
    }
    
    private func getMeals(for type: MealType) -> [Meal] {
        return weekMeals[selectedDay]?.filter { $0.mealType == type } ?? []
    }
    
    private func deleteMeal(_ meal: Meal) {
        weekMeals[selectedDay]?.removeAll { $0.id == meal.id }
        MealPlanStorage.saveMeals(weekMeals)
    }
}


struct MealTypeSection: View {
    let type: MealType
    let meals: [Meal]
    let onAdd: () -> Void
    let onDelete: (Meal) -> Void
    
    var body: some View {
        VStack(spacing: 0) {
           
            HStack(spacing: 12) {
                Image(systemName: type.icon)
                    .font(.system(size: 24))
                    .foregroundColor(.gray)
                
                Text(type.rawValue.uppercased())
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.gray)
                
                Spacer()
                
                Button(action: onAdd) {
                    ZStack {
                        Circle()
                            .fill(Color.teal)
                            .frame(width: 40, height: 40)
                        
                        Image(systemName: "plus")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
            .background(Color(UIColor.systemBackground))
            
            
            if !meals.isEmpty {
                VStack(spacing: 0) {
                    ForEach(meals) { meal in
                        MealRowCard(meal: meal, onDelete: {
                            withAnimation {
                                onDelete(meal)
                            }
                        })
                    }
                }
            }
            
            Rectangle()
                .fill(Color(UIColor.systemGroupedBackground))
                .frame(height: 8)
        }
    }
}


struct MealRowCard: View {
    let meal: Meal
    let onDelete: () -> Void
    @State private var showDeleteAlert = false
    
    var body: some View {
        HStack(spacing: 16) {
            
            if let uiImage = meal.loadImage() {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipped()
            } else {
                Rectangle()
                    .fill(Color(UIColor.systemGray5))
                    .frame(width: 100, height: 100)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 30))
                            .foregroundColor(.gray)
                    )
            }
            
            
            VStack(alignment: .leading, spacing: 8) {
                Text(meal.name)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                HStack(spacing: 16) {
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                        Text(meal.time)
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: "flame.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                        Text("\(meal.calories)")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: "person.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                        Text("\(meal.servings)")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                }
            }
            
            Spacer()
            
            
            Button(action: {
                showDeleteAlert = true
            }) {
                Image(systemName: "trash")
                    .font(.system(size: 16))
                    .foregroundColor(.red)
                    .frame(width: 32, height: 32)
            }
            .padding(.trailing, 8)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 20)
        .background(Color(UIColor.systemBackground))
        .alert("Delete Meal", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                onDelete()
            }
        } message: {
            Text("Are you sure you want to delete \(meal.name)?")
        }
    }
}


struct AddMealView: View {
    var day: String
    var mealType: MealType
    @Binding var weekMeals: [String: [Meal]]
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var time = "10m"
    @State private var calories = "8"
    @State private var servings = "1"
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false
    
    var isFormValid: Bool {
        !name.isEmpty
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 25) {
                    
                    if let image = selectedImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay(
                                Button(action: { showImagePicker = true }) {
                                    Image(systemName: "camera.fill")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                        .frame(width: 50, height: 50)
                                        .background(Color.black.opacity(0.6))
                                        .clipShape(Circle())
                                }
                                .padding(15),
                                alignment: .bottomTrailing
                            )
                    } else {
                        Button(action: { showImagePicker = true }) {
                            VStack(spacing: 12) {
                                Image(systemName: "camera.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.teal)
                                Text("Add Photo")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.teal)
                            }
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .background(Color.teal.opacity(0.1))
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.teal.opacity(0.3), style: StrokeStyle(lineWidth: 2, dash: [10]))
                            )
                        }
                    }
                    
                    
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Meal Name")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                            
                            TextField("Enter meal name", text: $name)
                                .padding()
                                .background(Color(UIColor.systemBackground))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                        }
                        
                        HStack(spacing: 12) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Time")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                
                                TextField("10m", text: $time)
                                    .padding()
                                    .background(Color(UIColor.systemBackground))
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                    )
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Servings")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                                
                                TextField("1", text: $servings)
                                    .keyboardType(.numberPad)
                                    .padding()
                                    .background(Color(UIColor.systemBackground))
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                    )
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Calories")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                            
                            TextField("8", text: $calories)
                                .keyboardType(.numberPad)
                                .padding()
                                .background(Color(UIColor.systemBackground))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                        }
                    }
                    
                    Button(action: saveMeal) {
                        Text("Save Meal")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                isFormValid ? Color.orange : Color.gray
                            )
                            .cornerRadius(12)
                    }
                    .disabled(!isFormValid)
                }
                .padding(20)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Add \(mealType.rawValue)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $selectedImage)
            }
        }
    }
    
    private func saveMeal() {
        let imageName = MealPlanStorage.saveImage(selectedImage)
        let newMeal = Meal(
            name: name,
            time: time,
            calories: Int(calories) ?? 0,
            servings: Int(servings) ?? 1,
            imageName: imageName ?? "",
            mealType: mealType
        )
        
        if weekMeals[day] != nil {
            weekMeals[day]?.append(newMeal)
        } else {
            weekMeals[day] = [newMeal]
        }
        
        MealPlanStorage.saveMeals(weekMeals)
        dismiss()
    }
}


enum MealType: String, Codable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    
    var icon: String {
        switch self {
        case .breakfast: return "cup.and.saucer.fill"
        case .lunch: return "fork.knife"
        case .dinner: return "fork.knife"
        }
    }
}

struct Meal: Identifiable, Codable {
    let id: UUID
    let name: String
    let time: String
    let calories: Int
    let servings: Int
    let imageName: String
    let mealType: MealType
    
    init(name: String, time: String, calories: Int, servings: Int, imageName: String, mealType: MealType) {
        self.id = UUID()
        self.name = name
        self.time = time
        self.calories = calories
        self.servings = servings
        self.imageName = imageName
        self.mealType = mealType
    }
    
    func loadImage() -> UIImage? {
        guard !imageName.isEmpty else { return nil }
        let url = MealPlanStorage.getDocumentsDirectory().appendingPathComponent(imageName)
        return UIImage(contentsOfFile: url.path)
    }
}

struct MealPlanStorage {
    static let mealsKey = "weekMealsKey"
    
    static func saveMeals(_ meals: [String: [Meal]]) {
        if let data = try? JSONEncoder().encode(meals) {
            UserDefaults.standard.set(data, forKey: mealsKey)
        }
    }
    
    static func loadMeals() -> [String: [Meal]] {
        if let data = UserDefaults.standard.data(forKey: mealsKey),
           let meals = try? JSONDecoder().decode([String: [Meal]].self, from: data) {
            return meals
        }
        
        return [
            "Monday": [], "Tuesday": [], "Wednesday": [], "Thursday": [],
            "Friday": [], "Saturday": [], "Sunday": []
        ]
    }
    
    static func saveImage(_ image: UIImage?) -> String? {
        guard let image = image else { return nil }
        let filename = UUID().uuidString + ".jpg"
        let url = getDocumentsDirectory().appendingPathComponent(filename)
        if let data = image.jpegData(compressionQuality: 0.8) {
            try? data.write(to: url)
            return filename
        }
        return nil
    }
    
    static func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.dismiss) var dismiss
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.allowsEditing = true
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        init(_ parent: ImagePicker) { self.parent = parent }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.editedImage] as? UIImage ?? info[.originalImage] as? UIImage {
                parent.image = uiImage
            }
            parent.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

#Preview {
    MealPlanView()
}
