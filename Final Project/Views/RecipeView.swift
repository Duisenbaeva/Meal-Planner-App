//
//  RecipeView.swift
//  Final Project
//

import SwiftUI


struct SpoonacularRecipe: Codable, Identifiable {

    let id: Int
    let title: String
    let image: String
    let servings: Int?
    let readyInMinutes: Int?
}

struct RecipeSearchResponse: Codable {
    let results: [SpoonacularRecipe]
}


class RecipeViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var apiRecipes: [SpoonacularRecipe] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiKey = "fa94ed9d6fd34119bfbed4562f09e671"
    private var searchTask: Task<Void, Never>?
    
    func searchRecipes() {
        searchTask?.cancel()
        
        guard !searchText.isEmpty else {
            apiRecipes = []
            return
        }
        
        searchTask = Task {
            await performSearch()
        }
    }
    
    @MainActor
    private func performSearch() async {
        isLoading = true
        errorMessage = nil
        
        let query = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString = "https://api.spoonacular.com/recipes/complexSearch?query=\(query)&number=20&addRecipeInformation=true&apiKey=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(RecipeSearchResponse.self, from: data)
            apiRecipes = response.results
        } catch {
            errorMessage = "Error: \(error.localizedDescription)"
            apiRecipes = []
        }
        
        isLoading = false
    }
}

struct RecipeView: View {
    
    @StateObject private var viewModel = RecipeViewModel()
    @Binding var showCircle: Bool
    
    let localRecipes: [Recipe] = [
        Recipe(title: "30-Minute Dinner", imageName: "img1", serves: 3, time: "28m"),
        Recipe(title: "Banana Chia Pudding", imageName: "img2", serves: 2, time: "5m"),
        Recipe(title: "Best Protein Mug Cake", imageName: "img3", serves: 1, time: "2m"),
        Recipe(title: "Blackberry Bread", imageName: "img4", serves: 10, time: "1h"),
        Recipe(title: "Chocolate Chip Cookies", imageName: "img5", serves: 12, time: "10m"),
        Recipe(title: "Easy Gluten Free Brioche", imageName: "img6", serves: 12, time: "40m")
    ]
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Recipes, Ingredients and More", text: $viewModel.searchText)
                        .font(.system(size: 16))
                        .onChange(of: viewModel.searchText) { _, _ in
                            viewModel.searchRecipes()
                        }
                    
                    if !viewModel.searchText.isEmpty {
                        Button(action: {
                            viewModel.searchText = ""
                            viewModel.apiRecipes = []
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(18)
                .padding(.horizontal)
                .padding(.top, 10)
               
                Text(viewModel.searchText.isEmpty ? "All Recipes" : "Search Results")
                    .font(.system(size: 28, weight: .bold))
                    .padding(.horizontal)
                    .padding(.top, 15)
               
                if viewModel.isLoading {
                    Spacer()
                    HStack {
                        Spacer()
                        ProgressView()
                            .scaleEffect(1.5)
                        Spacer()
                    }
                    Spacer()
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    Text(error)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                    Spacer()
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 18),
                            GridItem(.flexible(), spacing: 18)
                        ], spacing: 18) {
                            
                            if viewModel.searchText.isEmpty {
                              
                                ForEach(localRecipes) { recipe in
                                    NavigationLink(destination: RecipeDetailView(showCircle: $showCircle, recipe: recipe)) {
                                        RecipeCard(showCircle: $showCircle, recipe: recipe)
                                    }
                                    .buttonStyle(.plain)
                                }
                            } else {
                               
                                ForEach(viewModel.apiRecipes) { apiRecipe in
                                    NavigationLink(destination: APIRecipeDetailView(showCircle: $showCircle, recipe: apiRecipe)) {
                                        APIRecipeCard(showCircle: $showCircle, recipe: apiRecipe)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 30)
                    }
                }
            }
            .navigationBarItems(
                trailing:
                    Button(action: {}) {
                        Image(systemName: "plus")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
            )
        }
    }
}


struct APIRecipeCard: View {
    @Binding var showCircle: Bool
    let recipe: SpoonacularRecipe
    @State private var imageData: Data?
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            
            if let imageData = imageData, let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width / 2.3, height: 170)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(radius: 4)
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: UIScreen.main.bounds.width / 2.3, height: 170)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .overlay(
                        ProgressView()
                    )
            }
            
     
            VStack(alignment: .leading, spacing: 8) {
                
                Text(recipe.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .shadow(radius: 6)
                    .lineLimit(2)
                
                HStack(spacing: 10) {
                    
                    if let servings = recipe.servings {
                        HStack(spacing: 4) {
                            Image(systemName: "person.2.fill")
                                .font(.system(size: 11))
                            Text("\(servings)")
                                .font(.system(size: 11))
                        }
                        .foregroundColor(.white)
                    }
                    
                    if let time = recipe.readyInMinutes {
                        HStack(spacing: 4) {
                            Image(systemName: "clock")
                                .font(.system(size: 11))
                            Text("\(time)m")
                                .font(.system(size: 11))
                        }
                        .foregroundColor(.white)
                    }
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.22))
                .cornerRadius(12)
            }
            .padding(10)
        }
        .onAppear {
            showCircle = false
            loadImage()
        }
    }
    
    private func loadImage() {
        guard let url = URL(string: recipe.image) else { return }
        
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                await MainActor.run {
                    self.imageData = data
                }
            } catch {
                print("Image load error: \(error)")
            }
        }
    }
}

struct RecipeCard: View {
    @Binding var showCircle: Bool
    let recipe: Recipe
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width / 2.3, height: 170)
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .shadow(radius: 4)
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text(recipe.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .shadow(radius: 6)
                    .lineLimit(2)
                
                HStack(spacing: 10) {
                    
                    HStack(spacing: 4) {
                        Image(systemName: "person.2.fill")
                            .font(.system(size: 11))
                        Text("\(recipe.serves)")
                            .font(.system(size: 11))
                    }
                    .foregroundColor(.white)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 11))
                        Text(recipe.time)
                            .font(.system(size: 11))
                    }
                    .foregroundColor(.white)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.22))
                .cornerRadius(12)
            }
            .padding(10)
        }
        .onAppear {
            showCircle = false
        }
    }
}

struct Recipe: Identifiable {
    let id = UUID()
    let title: String
    let imageName: String
    let serves: Int
    let time: String
}


struct APIRecipeDetailView: View {
    @Binding var showCircle: Bool
    let recipe: SpoonacularRecipe
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(recipe.title)
                    .font(.title)
                    .bold()
                
                AsyncImage(url: URL(string: recipe.image)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                if let servings = recipe.servings {
                    Text("Serves: \(servings)")
                }
                
                if let time = recipe.readyInMinutes {
                    Text("Ready in: \(time) minutes")
                }
            }
            .padding()
        }
        .onAppear {
            showCircle = false
        }
    }
}

#Preview {
    RecipeView(showCircle: .constant(false))
}
