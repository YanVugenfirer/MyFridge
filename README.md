# MyFridge - iPad Food Management App

A simple and intuitive iPad app to keep track of food items in your refrigerator, organized into two main categories: prepared food and raw food.

## Features

### 📱 **Two Food Categories**
- **Prepared Food**: Already cooked meals that need to be eaten in the next few days
- **Raw Food**: Fresh ingredients that should be processed or prepared today or tomorrow

### 🖼️ **Easy Image Management**
- Take photos directly with the camera
- Select images from your photo library
- Choose from preset food items with default images
- All images are automatically compressed and stored locally

### 📝 **Simple Food Management**
- Add food items with name and picture
- Beautiful grid layout optimized for iPad
- Quick add functionality with preset food items
- Clean, modern interface with intuitive icons

### 🗑️ **Effortless Deletion**
- Swipe any food card to delete
- Confirmation dialog prevents accidental deletions
- Smooth animations for better user experience

## How to Use

### Adding Food Items
1. Tap the **+** button in the top-right corner
2. Choose between taking a photo, selecting from library, or using presets
3. Enter the food name
4. Tap **Add** to save the item

### Switching Categories
- Use the category tabs at the top to switch between "Prepared Food" and "Raw Food"
- Each category has its own icon and color scheme for easy identification

### Deleting Items
- Drag any food card in any direction
- Confirm deletion in the alert dialog
- The item will be permanently removed from your list

## Technical Requirements

- **Platform**: iPad only
- **iOS Version**: iOS 17.2 or later
- **Camera**: Required for taking photos
- **Photo Library**: Optional for selecting existing images

## Permissions

The app requests the following permissions:
- **Camera Access**: To take photos of food items
- **Photo Library Access**: To select existing images

## Data Storage

- All food items are stored locally on your device
- Images are compressed and saved as JPEG data
- Data persists between app launches using UserDefaults

## Getting Started

1. Open the project in Xcode 15.2 or later
2. Select an iPad simulator or connect an iPad device
3. Build and run the project
4. Grant camera and photo library permissions when prompted
5. Start adding your food items!

## App Structure

- `MyFridgeApp.swift` - Main app entry point
- `ContentView.swift` - Main interface with category tabs
- `FoodItem.swift` - Data models and storage management
- `FoodListView.swift` - Grid layout and swipe-to-delete functionality
- `AddFoodView.swift` - Add new food items interface
- `ImagePicker.swift` - Camera and photo library integration
- `PresetFoods.swift` - Predefined food items for quick adding

Enjoy keeping track of your fridge contents with MyFridge! 🧊
