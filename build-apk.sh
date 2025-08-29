#!/bin/bash

# Boozin Fitness App - Build Script
# This script builds the release APK and names it 'boozin.apk'
# Compatible with Flutter 3.32.5 and Dart 3.8.1

echo "Starting Boozin Fitness App APK build process..."
echo "Compatible Flutter version: 3.32.5"
echo "Compatible Dart version: 3.8.1"
echo ""

# Check Flutter version
echo "Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "Error: Flutter is not installed or not in PATH"
    exit 1
fi

echo "Current Flutter version information:"
flutter --version
echo ""

echo "Current Dart version information:"
dart --version
echo ""

# Clean previous builds
echo "Cleaning previous build artifacts..."
flutter clean

# Get dependencies
echo "Getting Flutter dependencies..."
flutter pub get

# Build release APK
echo "Building release APK..."
echo "Note: This will create a single universal APK (not split by architecture)"
flutter build apk --release

# Check if build was successful
if [ $? -ne 0 ]; then
    echo "Error: APK build failed"
    exit 1
fi

# Create release directory if it doesn't exist
echo "Creating release directory..."
mkdir -p release

# Copy and rename the APK
if [ -f "build/app/outputs/flutter-apk/app-release.apk" ]; then
    echo "Copying APK to release directory..."
    cp build/app/outputs/flutter-apk/app-release.apk release/boozin.apk
    echo "Main APK created successfully: release/boozin.apk"
else
    echo "Error: APK not found at expected location!"
    echo "Expected path: build/app/outputs/flutter-apk/app-release.apk"
    exit 1
fi

# Generate build info
echo "Generating build information..."
echo "Build Information:" > release/build-info.txt
echo "Build Date: $(date)" >> release/build-info.txt
echo "Flutter Version: $(flutter --version | head -1)" >> release/build-info.txt
echo "Dart Version: $(dart --version)" >> release/build-info.txt
echo "Compatible Flutter Version: 3.32.5" >> release/build-info.txt
echo "Compatible Dart Version: 3.8.1" >> release/build-info.txt
echo "Commit: $(git rev-parse --short HEAD 2>/dev/null || echo 'N/A')" >> release/build-info.txt
echo "Build completed successfully: $(date)" >> release/build-info.txt
echo "Build info created: release/build-info.txt"

echo ""
echo "Build completed successfully!"
echo "APK available in the 'release' directory:"
ls -la release/

echo ""
echo "To install on device:"
echo "   adb install -r release/boozin.apk"
echo ""
echo "For local development, ensure you have:"
echo "   - Flutter 3.32.5 installed"
echo "   - Dart 3.8.1 available"
echo "   - Android SDK configured"
