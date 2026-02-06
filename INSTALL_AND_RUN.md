# 🚀 OTT App - Installation & Quick Run

## ⚡ Express Installation (5 minutes)

### Step 1: Open Terminal
Navigate to the ott_app folder in your terminal or VS Code.

```bash
cd ott_app
```

### Step 2: Get Dependencies
Install all required Flutter packages.

```bash
flutter pub get
```

### Step 3: Run the App
Start the application on your emulator or device.

```bash
flutter run
```

That's it! Your OTT streaming app is now running! 🎉

---

## 💻 System Requirements

- **Flutter SDK**: 3.0.0 or higher
- **Dart SDK**: 3.0.0 or higher
- **Android**: 5.0+ (API 21+) or Android Emulator
- **iOS**: 11.0+ (Xcode 12+) or iOS Simulator
- **RAM**: 4GB minimum (8GB recommended)
- **Storage**: 2GB free space

---

## 📱 Running on Different Devices

### Android Emulator
```bash
# List available emulators
flutter emulators

# Launch specific emulator
flutter emulators --launch Pixel_4

# Run app
flutter run
```

### iOS Simulator
```bash
# Open iOS simulator
open -a Simulator

# Run app
flutter run -d iPhone
```

### Physical Android Device
1. Enable USB Debugging in Developer Options
2. Connect via USB
3. Run: `flutter run`

### Physical iPhone
1. Connect via USB
2. Trust the device
3. Run: `flutter run`

---

## 🎯 First Time Usage Guide

### Home Screen
- 👁️ **View Content**: Scroll down to see Trending, Coming Soon, Best for Kids
- 🔍 **Search**: Tap the search bar and type any movie name
- 📽️ **Open Movie**: Tap any movie tile to view details

### Movie Details
- ⏯️ **Play**: Tap the red play button
- 📌 **Watchlist**: Tap bookmark icon to save
- 📤 **Share**: Share movie with friends
- ⬇️ **Download**: Download for offline viewing
- 👥 **Cast**: Scroll to see actors and crew

### Navigation
- 🏠 **Home**: Browse movies
- 🏀 **Sports**: Sports content (coming soon)
- 📺 **Live**: Live streaming (coming soon)
- 📌 **My List**: Your saved watchlist
- 👤 **Profile**: Your account settings

---

## 🔧 Troubleshooting

### Problem: "Flutter command not found"
**Solution**: 
- Install Flutter SDK from flutter.dev
- Add Flutter to your PATH
- Restart terminal

### Problem: "Emulator won't start"
**Solution**:
```bash
# Check available emulators
flutter emulators

# Create new emulator in Android Studio
# Tools → Device Manager → Create Virtual Device
```

### Problem: "Port already in use"
**Solution**:
```bash
# Kill process on port
fuser -k 8080/tcp

# Or run on different port
flutter run -t lib/main.dart
```

### Problem: "Dependencies won't install"
**Solution**:
```bash
# Clear cache and get fresh
flutter clean
flutter pub get
```

### Problem: "App crashes on startup"
**Solution**:
```bash
# Run with verbose output
flutter run -v

# Check logs
flutter logs
```

---

## 📊 Sample Data Included

The app comes with built-in movies:
- **Trending**: Avengers Endgame, The Midnight Library, Stranger Things
- **Coming Soon**: Dora, Black Widow, Wednesday
- **Kids**: Inside Out, Frozen, The Lion King
- **Related**: Iron Man, Captain America, The Avengers

No login required! Start exploring immediately.

---

## 🎨 Features to Try

1. **Search**: Type "Avengers" to find all related movies
2. **Movie Details**: Tap any movie to see full information
3. **Watchlist**: Bookmark movies (try the toggle in details)
4. **Navigation**: Swipe through different tabs at the bottom
5. **Scrolling**: Explore horizontal and vertical scrolling
6. **Interactive**: Try all buttons and tap areas

---

## 📱 Build Release Version

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/apk/release/app-release.apk`

### iOS
```bash
flutter build ios --release
```
Open in Xcode for further distribution setup.

---

## 🔍 Quick Commands Reference

| Command | Purpose |
|---------|---------|
| `flutter run` | Run app (debug) |
| `flutter run -v` | Run with verbose output |
| `flutter run -d [device]` | Run on specific device |
| `flutter hot reload` | Live reload changes |
| `flutter clean` | Clean build artifacts |
| `flutter pub get` | Install dependencies |
| `flutter analyze` | Check code quality |
| `flutter test` | Run tests |
| `flutter build apk` | Build Android release |
| `flutter build ios` | Build iOS release |

---

## 📚 Documentation Files

After running the app, check these files for detailed info:

- **[QUICK_START.md](QUICK_START.md)** - Full getting started guide
- **[README.md](README.md)** - Project overview
- **[ARCHITECTURE.md](ARCHITECTURE.md)** - Technical details
- **[FEATURES_AND_SCREENSHOTS.md](FEATURES_AND_SCREENSHOTS.md)** - UI guide
- **[INDEX.md](INDEX.md)** - Complete documentation index

---

## 🎓 Learning Path

1. **Run the app** and explore all screens
2. **Check [FEATURES_AND_SCREENSHOTS.md](FEATURES_AND_SCREENSHOTS.md)** to understand UI
3. **Read [ARCHITECTURE.md](ARCHITECTURE.md)** to understand code structure
4. **Study lib/main.dart** to see app structure
5. **Explore lib/screens/** to see screen implementations
6. **Review lib/widgets/** to see reusable components
7. **Check lib/models/** to understand data structure

---

## ✨ Next Steps After Running

### To Modify the App:
1. Open `lib/main.dart` in your editor
2. Make changes
3. Press `R` in terminal to reload
4. See changes instantly!

### To Add New Movies:
1. Open `lib/data/movie_data.dart`
2. Add new Movie object to any list
3. Save and reload

### To Change Colors:
1. Open `lib/main.dart`
2. Find `theme: ThemeData(`
3. Change color values
4. Reload to see changes

### To Customize Layout:
1. Open relevant screen in `lib/screens/`
2. Modify widget structure
3. Test and iterate

---

## 🚀 You're Ready!

Your Flutter OTT application is set up and ready to explore!

**Next Action**: 
```bash
flutter run
```

Enjoy the app! 🎬📱✨

---

## 💬 Need Help?

- Check [QUICK_START.md](QUICK_START.md) for FAQs
- Review [ARCHITECTURE.md](ARCHITECTURE.md) for code structure
- Visit [Flutter Docs](https://flutter.dev/docs)
- Search [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

---

**Happy Streaming! 🍿🎥**
