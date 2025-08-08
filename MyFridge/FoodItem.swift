import SwiftUI
import Foundation

enum FoodCategory: String, CaseIterable, Codable {
    case prepared = "Prepared Food"
    case raw = "Raw Food"
}

struct FoodItem: Identifiable, Codable {
    let id: UUID
    let name: String
    let category: FoodCategory
    let imageData: Data?
    let dateAdded: Date
    let isPresetIcon: Bool
    let presetIconName: String?
    let presetIconColor: String?
    
    init(name: String, category: FoodCategory, imageData: Data? = nil, isPresetIcon: Bool = false, presetIconName: String? = nil, presetIconColor: String? = nil) {
        self.id = UUID()
        self.name = name
        self.category = category
        self.imageData = imageData
        self.dateAdded = Date()
        self.isPresetIcon = isPresetIcon
        self.presetIconName = presetIconName
        self.presetIconColor = presetIconColor
    }
    
    var image: UIImage? {
        guard let imageData = imageData else { return nil }
        return UIImage(data: imageData)
    }
}

class FoodStore: ObservableObject {
    @Published var foodItems: [FoodItem] = []
    
    private let saveKey = "SavedFoodItems"
    
    init() {
        loadFoodItems()
    }
    
    func addFoodItem(_ item: FoodItem) {
        foodItems.append(item)
        saveFoodItems()
    }
    
    func deleteFoodItem(_ item: FoodItem) {
        foodItems.removeAll { $0.id == item.id }
        saveFoodItems()
    }
    
    func foodItems(for category: FoodCategory) -> [FoodItem] {
        return foodItems.filter { $0.category == category }
    }
    
    private func saveFoodItems() {
        if let encoded = try? JSONEncoder().encode(foodItems) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadFoodItems() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([FoodItem].self, from: data) {
            foodItems = decoded
        }
    }
}
