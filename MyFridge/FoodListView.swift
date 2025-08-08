import SwiftUI

// Helper function to convert color string to SwiftUI Color
func colorFromString(_ colorString: String) -> Color {
    switch colorString.lowercased() {
    case "red": return .red
    case "orange": return .orange
    case "yellow": return .yellow
    case "green": return .green
    case "blue": return .blue
    case "purple": return .purple
    case "pink": return .pink
    case "brown": return .brown
    case "white": return .white
    case "mint": return .mint
    default: return .gray
    }
}

struct FoodListView: View {
    let foodItems: [FoodItem]
    let onDelete: (FoodItem) -> Void
    
    var body: some View {
        if foodItems.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: "refrigerator")
                    .font(.system(size: 60))
                    .foregroundColor(.gray.opacity(0.5))
                
                Text("No items yet")
                    .font(.title2)
                    .foregroundColor(.gray)
                
                Text("Tap the + button to add food items")
                    .font(.subheadline)
                    .foregroundColor(.gray.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
        } else {
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ], spacing: 16) {
                    ForEach(foodItems) { item in
                        FoodItemCard(item: item, onDelete: onDelete)
                    }
                }
                .padding()
            }
        }
    }
}

struct FoodItemCard: View {
    let item: FoodItem
    let onDelete: (FoodItem) -> Void
    @State private var dragOffset = CGSize.zero
    @State private var showingDeleteConfirmation = false
    
    var body: some View {
        VStack(spacing: 12) {
            // Image
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.1))
                    .aspectRatio(1, contentMode: .fit)
                
                if item.isPresetIcon && item.presetIconName != nil {
                    // Display preset icon
                    VStack {
                        Image(systemName: item.presetIconName!)
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(
                        Circle()
                            .fill(colorFromString(item.presetIconColor ?? "gray"))
                    )
                    .cornerRadius(12)
                } else if let image = item.image {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .clipped()
                        .cornerRadius(12)
                } else {
                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .foregroundColor(.gray.opacity(0.5))
                }
            }
            
            // Name
            Text(item.name)
                .font(.headline)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .foregroundColor(.primary)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
        )
        .scaleEffect(dragOffset == .zero ? 1.0 : 0.95)
        .offset(dragOffset)
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation
                }
                .onEnded { value in
                    if abs(value.translation.width) > 100 || abs(value.translation.height) > 100 {
                        showingDeleteConfirmation = true
                    }
                    withAnimation(.spring()) {
                        dragOffset = .zero
                    }
                }
        )
        .alert("Delete Item", isPresented: $showingDeleteConfirmation) {
            Button("Delete", role: .destructive) {
                withAnimation(.spring()) {
                    onDelete(item)
                }
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure you want to delete \"\(item.name)\"?")
        }
    }
}
