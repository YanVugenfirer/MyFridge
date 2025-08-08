import SwiftUI

struct AddFoodView: View {
    let category: FoodCategory
    let onAdd: (FoodItem) -> Void
    
    @Environment(\.presentationMode) var presentationMode
    @State private var foodName = ""
    @State private var selectedImage: UIImage?
    @State private var showingImagePicker = false
    @State private var showingPhotosPicker = false
    @State private var showingCamera = false
    @State private var showingPresets = false
    @State private var imageSourceType: UIImagePickerController.SourceType = .camera
    @State private var selectedPreset: PresetFood?
    
    private let presetFoods = PresetFoods.presets(for: .prepared) + PresetFoods.presets(for: .raw)
    
    var filteredPresets: [PresetFood] {
        presetFoods.filter { $0.category == category }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Image Section
                    VStack(spacing: 16) {
                        Text("Add Photo")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // Image Display
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.gray.opacity(0.1))
                                .frame(height: 200)
                            
                            if let image = selectedImage {
                                Image(uiImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 200)
                                    .clipped()
                                    .cornerRadius(16)
                            } else {
                                VStack(spacing: 12) {
                                    Image(systemName: "photo.badge.plus")
                                        .font(.system(size: 40))
                                        .foregroundColor(.gray)
                                    
                                    Text("No photo selected")
                                        .foregroundColor(.gray)
                                        .font(.subheadline)
                                }
                            }
                        }
                        
                        // Image Source Buttons
                        HStack(spacing: 16) {
                            Button(action: {
                                imageSourceType = .camera
                                selectedPreset = nil
                                showingCamera = true
                            }) {
                                Label("Camera", systemImage: "camera")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                            .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera))
                            
                            Button(action: {
                                selectedPreset = nil
                                showingPhotosPicker = true
                            }) {
                                Label("Photos", systemImage: "photo.on.rectangle")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                        }
                    }
                    
                    // Name Section
                    VStack(spacing: 16) {
                        Text("Food Name")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        TextField("Enter food name", text: $foodName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .font(.body)
                    }
                    
                    // Preset Foods Section
                    VStack(spacing: 16) {
                        HStack {
                            Text("Quick Add")
                                .font(.headline)
                            
                            Spacer()
                            
                            Button("View All") {
                                showingPresets = true
                            }
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        }
                        
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 12) {
                            ForEach(Array(filteredPresets.prefix(6)), id: \.name) { preset in
                                                            Button(action: {
                                foodName = preset.name
                                selectedImage = createPresetImage(for: preset)
                                selectedPreset = preset
                            }) {
                                    VStack(spacing: 8) {
                                        Circle()
                                            .fill(preset.color)
                                            .frame(width: 40, height: 40)
                                            .overlay(
                                                Image(systemName: preset.systemImageName)
                                                    .foregroundColor(.white)
                                                    .font(.title3)
                                            )
                                        
                                        Text(preset.name)
                                            .font(.caption)
                                            .multilineTextAlignment(.center)
                                            .foregroundColor(.primary)
                                    }
                                    .padding(8)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.gray.opacity(0.1))
                                    )
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
                .padding()
            }
            .navigationTitle("Add \(category.rawValue)")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden()
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        addFood()
                    }
                    .disabled(foodName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
        .sheet(isPresented: $showingCamera) {
            ImagePicker(selectedImage: $selectedImage, sourceType: .camera)
        }
        .sheet(isPresented: $showingPhotosPicker) {
            PhotosPicker(selectedImage: $selectedImage)
        }
        .sheet(isPresented: $showingPresets) {
            PresetFoodsView(
                category: category,
                onSelect: { preset in
                    foodName = preset.name
                    selectedImage = createPresetImage(for: preset)
                    selectedPreset = preset
                    showingPresets = false
                }
            )
        }
    }
    
    private func addFood() {
        let imageData = selectedImage?.jpegData(compressionQuality: 0.8)
        let foodItem = FoodItem(
            name: foodName.trimmingCharacters(in: .whitespacesAndNewlines),
            category: category,
            imageData: imageData,
            isPresetIcon: selectedPreset != nil,
            presetIconName: selectedPreset?.systemImageName,
            presetIconColor: selectedPreset?.color.description
        )
        
        onAdd(foodItem)
        presentationMode.wrappedValue.dismiss()
    }
    
    private func createPresetImage(for preset: PresetFood) -> UIImage {
        let size = CGSize(width: 200, height: 200)
        let renderer = UIGraphicsImageRenderer(size: size)
        
        return renderer.image { context in
            // Fill background with color
            if let cgColor = preset.color.cgColor {
                context.cgContext.setFillColor(cgColor)
                context.cgContext.fillEllipse(in: CGRect(origin: .zero, size: size))
            }
            
            // Add icon in the center
            let iconSize: CGFloat = 100
            let iconRect = CGRect(
                x: (size.width - iconSize) / 2,
                y: (size.height - iconSize) / 2,
                width: iconSize,
                height: iconSize
            )
            
            // Create SF Symbol as image
            if let systemImage = UIImage(systemName: preset.systemImageName) {
                let configuration = UIImage.SymbolConfiguration(pointSize: iconSize * 0.6, weight: .bold)
                let iconImage = systemImage.withConfiguration(configuration)
                
                // Draw the icon in white color
                context.cgContext.setFillColor(UIColor.white.cgColor)
                context.cgContext.setBlendMode(.normal)
                
                // Draw the icon
                iconImage.draw(in: iconRect, blendMode: .normal, alpha: 1.0)
            }
        }
    }
}

struct PresetFoodsView: View {
    let category: FoodCategory
    let onSelect: (PresetFood) -> Void
    
    @Environment(\.presentationMode) var presentationMode
    
    private var presets: [PresetFood] {
        PresetFoods.presets(for: category)
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 16) {
                    ForEach(presets, id: \.name) { preset in
                        Button(action: {
                            onSelect(preset)
                        }) {
                            VStack(spacing: 12) {
                                Circle()
                                    .fill(preset.color)
                                    .frame(width: 60, height: 60)
                                    .overlay(
                                        Image(systemName: preset.systemImageName)
                                            .foregroundColor(.white)
                                            .font(.title2)
                                    )
                                
                                Text(preset.name)
                                    .font(.subheadline)
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(.primary)
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.gray.opacity(0.1))
                            )
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("\(category.rawValue) Items")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}
