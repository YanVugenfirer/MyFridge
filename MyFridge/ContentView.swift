import SwiftUI

struct ContentView: View {
    @StateObject private var foodStore = FoodStore()
    @State private var selectedCategory: FoodCategory = .prepared
    @State private var showingAddFood = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Tab Bar
                HStack {
                    ForEach(FoodCategory.allCases, id: \.self) { category in
                        Button(action: {
                            selectedCategory = category
                        }) {
                            VStack(spacing: 8) {
                                Image(systemName: category == .prepared ? "takeoutbag.and.cup.and.straw" : "carrot")
                                    .font(.title2)
                                Text(category.rawValue)
                                    .font(.caption)
                                    .fontWeight(.medium)
                            }
                            .foregroundColor(selectedCategory == category ? .blue : .gray)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selectedCategory == category ? Color.blue.opacity(0.1) : Color.clear)
                            )
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                Divider()
                    .padding(.top, 8)
                
                // Food List
                FoodListView(
                    foodItems: foodStore.foodItems(for: selectedCategory),
                    onDelete: { item in
                        foodStore.deleteFoodItem(item)
                    }
                )
            }
            .navigationTitle("My Fridge")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddFood = true
                    }) {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddFood) {
                AddFoodView(
                    category: selectedCategory,
                    onAdd: { item in
                        foodStore.addFoodItem(item)
                    }
                )
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
