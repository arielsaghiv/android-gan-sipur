#!/bin/bash
# Build Linux desktop executable

export PATH="$PATH:/home/ariels/flutter/bin"

echo "🔨 Building Linux desktop app..."
flutter build linux --release

echo ""
echo "✅ Build complete!"
echo "📦 Executable location: build/linux/x64/release/bundle/android_gan_sipur"
echo ""
echo "To run: ./build/linux/x64/release/bundle/android_gan_sipur"
