import SwiftUI

struct PresetFood {
    let name: String
    let category: FoodCategory
    let systemImageName: String
    let color: Color
}

struct PresetFoods {
    static let preparedFoods: [PresetFood] = [
        PresetFood(name: "Leftover Pizza", category: .prepared, systemImageName: "fork.knife.circle.fill", color: .red),
        PresetFood(name: "Cooked Rice", category: .prepared, systemImageName: "bowl.fill", color: .orange),
        PresetFood(name: "Soup", category: .prepared, systemImageName: "cup.and.saucer.fill", color: .orange),
        PresetFood(name: "Pasta", category: .prepared, systemImageName: "fork.knife.circle.fill", color: .yellow),
        PresetFood(name: "Salad", category: .prepared, systemImageName: "leaf.fill", color: .green),
        PresetFood(name: "Sandwich", category: .prepared, systemImageName: "rectangle.stack.fill", color: .brown),
        PresetFood(name: "Casserole", category: .prepared, systemImageName: "oven.fill", color: .purple),
        PresetFood(name: "Stir Fry", category: .prepared, systemImageName: "flame.fill", color: .mint),
    ]
    
    static let rawFoods: [PresetFood] = [
        PresetFood(name: "Chicken Breast", category: .raw, systemImageName: "bird.fill", color: .pink),
        PresetFood(name: "Ground Beef", category: .raw, systemImageName: "circle.fill", color: .red),
        PresetFood(name: "Salmon Fillet", category: .raw, systemImageName: "fish.fill", color: .orange),
        PresetFood(name: "Broccoli", category: .raw, systemImageName: "leaf.fill", color: .green),
        PresetFood(name: "Carrots", category: .raw, systemImageName: "carrot.fill", color: .orange),
        PresetFood(name: "Bell Peppers", category: .raw, systemImageName: "circle.fill", color: .red),
        PresetFood(name: "Onions", category: .raw, systemImageName: "circle.fill", color: .white),
        PresetFood(name: "Spinach", category: .raw, systemImageName: "leaf.fill", color: .green),
        PresetFood(name: "Mushrooms", category: .raw, systemImageName: "circle.fill", color: .brown),
        PresetFood(name: "Tomatoes", category: .raw, systemImageName: "circle.fill", color: .red),
        PresetFood(name: "Eggs", category: .raw, systemImageName: "oval.fill", color: .yellow),
        PresetFood(name: "Milk", category: .raw, systemImageName: "drop.fill", color: .white),
    ]
    
    static func presets(for category: FoodCategory) -> [PresetFood] {
        switch category {
        case .prepared:
            return preparedFoods
        case .raw:
            return rawFoods
        }
    }
}
