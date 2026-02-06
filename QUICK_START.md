# OTT App - Quick Start Guide

## 📱 Application Overview

The OTT (Over-The-Top) streaming application is a professional media streaming platform built with Flutter. It showcases movies and TV shows with an engaging user interface, search functionality, and detailed content information.

## 🎯 Key Features

✅ **Home Screen** - Trending, Coming Soon, Best for Kids sections
✅ **Search** - Real-time movie/show search
✅ **Movie Details** - Comprehensive information with cast, crew, synopsis
✅ **Bottom Navigation** - 5 main sections (Home, Sports, Live, My List, Profile)
✅ **Dark Theme** - Modern, sleek interface optimized for content viewing
✅ **Interactive Elements** - Watchlist, Share, Download buttons

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart SDK
- Android Studio or Visual Studio Code with Flutter extension
- Emulator or physical Android/iOS device

### Installation Steps

#### 1. Navigate to Project Directory
```bash
cd ott_app
```

#### 2. Get Dependencies
```bash
flutter pub get
```

#### 3. Run the App
```bash
flutter run
```

OR with specific device:
```bash
flutter run -d [device_id]
```

#### 4. List Available Devices
```bash
flutter devices
```

## 📂 Project Structure

```
ott_app/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── models/movie.dart            # Movie data model
│   ├── screens/
│   │   ├── home_screen.dart         # Home with sections
│   │   ├── movie_detail_screen.dart # Movie details
│   │   ├── sports_screen.dart
│   │   ├── live_screen.dart
│   │   ├── my_list_screen.dart
│   │   └── profile_screen.dart
│   ├── widgets/
│   │   ├── movie_tile.dart          # Movie card
│   │   ├── search_bar.dart          # Search input
│   │   └── movie_section.dart       # Movie section
│   └── data/movie_data.dart         # Mock data
├── pubspec.yaml                     # Dependencies
├── README.md                        # Full documentation
└── ARCHITECTURE.md                  # Technical details
```

## 🎮 Using the Application

### 1. Home Screen
- **Browse Content**: Scroll through Trending, Coming Soon, Best for Kids
- **View Movie**: Tap any movie tile to see details
- **Search**: Tap search bar and type to find movies
- **Clear Search**: Tap X button to return to normal view

### 2. Movie Detail Screen
- **Watch Trailer**: Tap red play button
- **Add to Watchlist**: Click bookmark icon
- **Share**: Share movie with others
- **Download**: Download for offline viewing
- **View Cast**: Scroll through cast members
- **Related Videos**: See similar movies

### 3. Navigation Tabs
| Tab | Feature |
|-----|---------|
| 🏠 Home | Browse movies & shows |
| 🏀 Sports | Sports content (coming soon) |
| 📺 Live | Live streaming (coming soon) |
| 📌 My List | Your watchlist |
| 👤 Profile | Account & settings |

## 🛠️ Development

### Building for Release

#### Android APK
```bash
flutter build apk --release
```

#### Android App Bundle
```bash
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

### Running Tests
```bash
flutter test
```

### Code Analysis
```bash
flutter analyze
```

## 📊 Sample Movie Data

The app includes mock data with:
- **3 Trending Movies**: Avengers: Endgame, The Midnight Library, Stranger Things
- **3 Coming Soon**: Dora, Black Widow, Wednesday
- **3 Best for Kids**: Inside Out, Frozen, The Lion King
- **3 Related Videos**: Iron Man, Captain America, The Avengers

## 🎨 UI Components

### Color Scheme
- **Background**: Dark Grey (#212121)
- **Primary Accent**: Purple (#9C27B0)
- **Buttons**: Red (#F44336)
- **Text**: White & Light Grey
- **Borders**: 1px, Grey[800]

### Key Widgets
1. **MovieTile** - Movie card with image, title, rating
2. **SearchBar** - Search input with clear button
3. **MovieSection** - Horizontal scrollable list
4. **AppBar** - Top navigation with title
5. **BottomNavigationBar** - Bottom tab navigation

## 🔧 Troubleshooting

### App Won't Run
```bash
# Clean build artifacts
flutter clean

# Get dependencies again
flutter pub get

# Run with verbose output
flutter run -v
```

### Image Not Loading
- App uses placeholder URLs (via.placeholder.com)
- Replace with actual image URLs in production
- Consider caching with `cached_network_image` package

### Performance Issues
- Check device storage (minimum 2GB recommended)
- Ensure good internet connection
- Close background apps
- Update Flutter: `flutter upgrade`

## 📝 Key Files to Modify

### Add New Movie Sections
**File**: `lib/data/movie_data.dart`
```dart
static final List<Movie> newSection = [
  Movie(
    id: 1,
    title: 'Movie Title',
    // ... other properties
  ),
];
```

### Change Colors
**File**: `lib/main.dart`
```dart
theme: ThemeData(
  primaryColor: Colors.yourColor,
  // ... other theme properties
)
```

### Add New Navigation Tab
**File**: `lib/main.dart`
```dart
// Add to BottomNavigationBar items
BottomNavigationBarItem(
  icon: Icon(Icons.yourIcon),
  label: 'Your Tab',
),

// Add new screen to _screens list
const YourScreen(),
```

## 🚢 Deployment

### Google Play Store
1. Create release APK: `flutter build apk --release`
2. Sign APK with keystore
3. Upload to Google Play Console
4. Fill app details and release

### Apple App Store
1. Create iOS build: `flutter build ios --release`
2. Open project in Xcode
3. Configure signing certificates
4. Upload to App Store Connect

## 📚 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Material Design Guidelines](https://material.io/design)
- [Flutter Packages](https://pub.dev/packages)

## 🤝 Contributing

When adding features:
1. Follow Dart style guidelines
2. Use meaningful variable names
3. Add comments for complex logic
4. Keep functions small and focused
5. Test on both Android and iOS

## 📞 Support

For issues or questions:
1. Check ARCHITECTURE.md for technical details
2. Review README.md for documentation
3. Check Flutter official documentation
4. Visit Stack Overflow with [flutter] tag

## ✨ Future Enhancements

- [ ] Backend API integration
- [ ] User authentication
- [ ] Streaming video playback
- [ ] Offline download management
- [ ] Push notifications
- [ ] Dark/Light theme toggle
- [ ] Multi-language support
- [ ] Social features (ratings, reviews)
- [ ] Recommendation engine
- [ ] Payment integration

---

**Version**: 1.0.0
**Last Updated**: 2026
**Flutter Version**: 3.0.0+
**Dart Version**: 3.0.0+
