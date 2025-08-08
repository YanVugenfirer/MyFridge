#!/usr/bin/env swift

import Foundation
import CoreGraphics
import ImageIO

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

// App Icon Generator for MyFridge
// This script creates app icons in various sizes required for iOS apps

func createAppIcon(size: CGSize) -> CGImage? {
    #if canImport(UIKit)
    let renderer = UIGraphicsImageRenderer(size: size)
    let image = renderer.image { context in
        // Background gradient (blue to light blue)
        let colors = [UIColor.systemBlue.cgColor, UIColor.systemTeal.cgColor]
        let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors as CFArray, locations: [0.0, 1.0])!
        
        context.cgContext.drawLinearGradient(gradient, 
                                           start: CGPoint(x: 0, y: 0), 
                                           end: CGPoint(x: size.width, y: size.height), 
                                           options: [])
        
        // White refrigerator shape
        let fridgeRect = CGRect(x: size.width * 0.2, y: size.height * 0.15, 
                               width: size.width * 0.6, height: size.height * 0.7)
        
        // Main fridge body
        context.cgContext.setFillColor(UIColor.white.cgColor)
        context.cgContext.fillEllipse(in: CGRect(x: fridgeRect.minX, y: fridgeRect.minY, 
                                                width: fridgeRect.width, height: fridgeRect.height * 0.9))
        
        // Fridge door line
        context.cgContext.setStrokeColor(UIColor.lightGray.cgColor)
        context.cgContext.setLineWidth(2)
        context.cgContext.move(to: CGPoint(x: fridgeRect.midX, y: fridgeRect.minY + fridgeRect.height * 0.4))
        context.cgContext.addLine(to: CGPoint(x: fridgeRect.maxX - 10, y: fridgeRect.minY + fridgeRect.height * 0.4))
        context.cgContext.strokePath()
        
        // Door handle
        let handleRect = CGRect(x: fridgeRect.maxX - 15, y: fridgeRect.midY - 8, width: 6, height: 16)
        context.cgContext.setFillColor(UIColor.darkGray.cgColor)
        context.cgContext.fillEllipse(in: handleRect)
        
        // Food icon (apple symbol)
        if let appleImage = UIImage(systemName: "apple.logo") {
            let iconSize: CGFloat = size.width * 0.25
            let iconRect = CGRect(x: (size.width - iconSize) / 2, 
                                 y: fridgeRect.minY + fridgeRect.height * 0.2, 
                                 width: iconSize, height: iconSize)
            
            context.cgContext.setFillColor(UIColor.systemRed.cgColor)
            appleImage.draw(in: iconRect, blendMode: .normal, alpha: 0.8)
        }
    }
    return image.cgImage
    #else
    return nil
    #endif
}

// Icon sizes for iOS apps
let iconSizes: [CGFloat] = [20, 29, 40, 58, 60, 76, 80, 87, 120, 152, 167, 180, 1024]

print("Creating app icons for MyFridge...")

for size in iconSizes {
    let iconSize = CGSize(width: size, height: size)
    
    if let cgImage = createAppIcon(size: iconSize) {
        let filename = "AppIcon-\(Int(size))x\(Int(size)).png"
        let url = URL(fileURLWithPath: filename)
        
        if let destination = CGImageDestinationCreateWithURL(url as CFURL, kUTTypePNG, 1, nil) {
            CGImageDestinationAddImage(destination, cgImage, nil)
            CGImageDestinationFinalize(destination)
            print("Created: \(filename)")
        }
    }
}

print("App icon generation complete!")
print("Place the generated PNG files in your Assets.xcassets/AppIcon.appiconset/ folder")
