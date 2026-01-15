////
////  RecipeAPIService.swift
////  Final Project
////
////  Created by diana on 13.12.2025.
////
//
//import SwiftUI
//
//struct RecipeAPIService {
//    static func searchMeal(name: String, completion: @escaping (Bool) -> Void) {
//        let urlString = "https://www.themealdb.com/api/json/v1/1/search.php?s=\(name)"
//            .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
//
//        guard let url = URL(string: urlString) else {
//            completion(false)
//            return
//        }
//
//        URLSession.shared.dataTask(with: url) { data, _, _ in
//            guard let data = data else {
//                completion(false)
//                return
//            }
//
//            let result = (try? JSONDecoder().decode(MealResponse.self, from: data)) != nil
//            completion(result)
//        }.resume()
//    }
//}
