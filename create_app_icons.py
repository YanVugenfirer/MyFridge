#!/usr/bin/env python3

"""
App Icon Generator for MyFridge
Creates iOS app icons in all required sizes
"""

try:
    from PIL import Image, ImageDraw, ImageFont
    import os
except ImportError:
    print("PIL (Pillow) is required. Install with: pip install Pillow")
    exit(1)

def create_fridge_icon(size):
    """Create a fridge icon with the specified size"""
    # Create image with blue gradient background
    img = Image.new('RGBA', (size, size), (70, 130, 180, 255))  # Steel blue
    draw = ImageDraw.Draw(img)
    
    # Calculate dimensions
    margin = size * 0.15
    fridge_width = size * 0.6
    fridge_height = size * 0.75
    fridge_x = (size - fridge_width) // 2
    fridge_y = margin
    
    # Draw fridge body (rounded rectangle)
    corner_radius = size * 0.08
    fridge_coords = [fridge_x, fridge_y, fridge_x + fridge_width, fridge_y + fridge_height]
    
    # Draw main fridge body in white
    draw.rounded_rectangle(fridge_coords, radius=corner_radius, fill=(245, 245, 245, 255), outline=(200, 200, 200, 255), width=2)
    
    # Draw freezer compartment (top 1/3)
    freezer_height = fridge_height * 0.35
    freezer_coords = [fridge_x, fridge_y, fridge_x + fridge_width, fridge_y + freezer_height]
    draw.rounded_rectangle(freezer_coords, radius=corner_radius//2, fill=None, outline=(180, 180, 180, 255), width=1)
    
    # Draw fridge door handle
    handle_width = size * 0.03
    handle_height = size * 0.12
    handle_x = fridge_x + fridge_width - handle_width - size * 0.05
    handle_y = fridge_y + fridge_height * 0.6
    handle_coords = [handle_x, handle_y, handle_x + handle_width, handle_y + handle_height]
    draw.rounded_rectangle(handle_coords, radius=handle_width//2, fill=(100, 100, 100, 255))
    
    # Draw freezer handle
    freezer_handle_y = fridge_y + freezer_height * 0.7
    freezer_handle_coords = [handle_x, freezer_handle_y, handle_x + handle_width, freezer_handle_y + handle_height * 0.6]
    draw.rounded_rectangle(freezer_handle_coords, radius=handle_width//2, fill=(100, 100, 100, 255))
    
    # Draw food items inside (colorful circles)
    food_size = size * 0.08
    
    # Apple (red)
    apple_x = fridge_x + fridge_width * 0.25
    apple_y = fridge_y + fridge_height * 0.5
    draw.ellipse([apple_x, apple_y, apple_x + food_size, apple_y + food_size], fill=(220, 50, 50, 255))
    
    # Orange (orange)
    orange_x = fridge_x + fridge_width * 0.65
    orange_y = fridge_y + fridge_height * 0.45
    draw.ellipse([orange_x, orange_y, orange_x + food_size, orange_y + food_size], fill=(255, 140, 0, 255))
    
    # Lettuce (green)
    lettuce_x = fridge_x + fridge_width * 0.45
    lettuce_y = fridge_y + fridge_height * 0.65
    draw.ellipse([lettuce_x, lettuce_y, lettuce_x + food_size, lettuce_y + food_size], fill=(100, 200, 100, 255))
    
    # Add app name text for larger sizes
    if size >= 120:
        try:
            # Try to use a system font
            font_size = max(10, size // 25)
            font = ImageFont.load_default()
            
            # Draw "MyFridge" text at bottom
            text = "MyFridge"
            text_bbox = draw.textbbox((0, 0), text, font=font)
            text_width = text_bbox[2] - text_bbox[0]
            text_x = (size - text_width) // 2
            text_y = size - margin // 2 - (text_bbox[3] - text_bbox[1])
            
            # Draw text shadow
            draw.text((text_x + 1, text_y + 1), text, fill=(0, 0, 0, 128), font=font)
            # Draw main text
            draw.text((text_x, text_y), text, fill=(255, 255, 255, 255), font=font)
        except:
            pass  # Skip text if font loading fails
    
    return img

def main():
    """Generate all required iOS app icon sizes"""
    # iOS app icon sizes (in points, we'll create @1x, @2x, @3x as needed)
    icon_sizes = [
        (20, "20pt"),      # iPhone notification
        (29, "29pt"),      # iPhone settings
        (40, "40pt"),      # iPhone spotlight
        (58, "29pt@2x"),   # iPhone settings @2x
        (60, "60pt"),      # iPhone app
        (76, "76pt"),      # iPad app
        (80, "40pt@2x"),   # iPhone spotlight @2x
        (87, "29pt@3x"),   # iPhone settings @3x
        (120, "60pt@2x"),  # iPhone app @2x
        (152, "76pt@2x"),  # iPad app @2x
        (167, "83.5pt@2x"), # iPad Pro app @2x
        (180, "60pt@3x"),  # iPhone app @3x
        (1024, "1024pt"),  # App Store
    ]
    
    print("🧊 Creating MyFridge app icons...")
    
    # Create icons directory
    icons_dir = "AppIcons"
    os.makedirs(icons_dir, exist_ok=True)
    
    for size, description in icon_sizes:
        print(f"Creating {size}x{size} icon ({description})...")
        
        # Create the icon
        icon = create_fridge_icon(size)
        
        # Save the icon
        filename = f"AppIcon-{size}x{size}.png"
        filepath = os.path.join(icons_dir, filename)
        icon.save(filepath, "PNG")
        
        print(f"✅ Saved: {filepath}")
    
    print(f"\n🎉 All icons created successfully in '{icons_dir}' folder!")
    print("\n📱 To use these icons:")
    print("1. Open your Xcode project")
    print("2. Navigate to Assets.xcassets > AppIcon")
    print("3. Drag and drop the appropriate sized PNG files into the corresponding slots")
    print("4. The naming convention matches iOS requirements")
    
    # Create Contents.json for the app icon set
    contents_json = '''{
  "images" : [
    {
      "filename" : "AppIcon-40x40.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "40x40"
    },
    {
      "filename" : "AppIcon-80x80.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "40x40"
    },
    {
      "filename" : "AppIcon-76x76.png",
      "idiom" : "ipad",
      "scale" : "1x",
      "size" : "76x76"
    },
    {
      "filename" : "AppIcon-152x152.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "76x76"
    },
    {
      "filename" : "AppIcon-167x167.png",
      "idiom" : "ipad",
      "scale" : "2x",
      "size" : "83.5x83.5"
    },
    {
      "filename" : "AppIcon-1024x1024.png",
      "idiom" : "ios-marketing",
      "scale" : "1x",
      "size" : "1024x1024"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}'''
    
    with open(os.path.join(icons_dir, "Contents.json"), "w") as f:
        f.write(contents_json)
    
    print("📄 Created Contents.json for easy import into Xcode")

if __name__ == "__main__":
    main()
