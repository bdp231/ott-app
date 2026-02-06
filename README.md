# Flutter OTT App

A professional Over-The-Top (OTT) media streaming application built with Flutter, showcasing movies, TV shows, and recommendations with an intuitive user interface.

## Features

- **Home Screen**: Display trending movies, coming soon content, and best for kids sections
- **Movie Details**: Comprehensive movie information including cast, director, synopsis, and related content
- **Search Functionality**: Quick search across all movies and shows
- **Bottom Navigation**: Easy navigation between Home, Sports, Live, My List, and Profile sections
- **Responsive Design**: Clean, modern UI with dark theme optimized for viewing content
- **Interactive Elements**: 
  - Watchlist management
  - Share functionality
  - Download options
  - Cast and crew information
  - Related videos section

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── models/
│   └── movie.dart           # Movie data model
├── screens/
│   ├── home_screen.dart     # Home screen with sections
│   ├── movie_detail_screen.dart  # Movie details page
│   ├── sports_screen.dart   # Sports content
│   ├── live_screen.dart     # Live streaming
│   ├── my_list_screen.dart  # Watchlist
│   └── profile_screen.dart  # User profile
├── widgets/
│   ├── movie_tile.dart      # Movie card widget
│   ├── search_bar.dart      # Search input widget
│   └── movie_section.dart   # Movie section with horizontal scroll
└── data/
    └── movie_data.dart      # Mock movie data
```

## Dependencies

- flutter: SDK framework
- cupertino_icons: Icon library
- http: HTTP requests (if needed for API integration)
- intl: Internationalization library

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio or Xcode (for device emulation)

### Installation

1. Clone or extract the project:
```bash
cd ott_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Key Components

### Movie Model
- Stores movie data: title, description, rating, cast, crew info
- Supports poster, backdrop images, and metadata

### Screens
- **HomeScreen**: Features trending, coming soon, and kids sections
- **MovieDetailScreen**: Full movie information with cast, crew, and related videos
- **Navigation Screens**: Sports, Live, MyList, and Profile

### Widgets
- **MovieTile**: Reusable movie card with image, title, genre, and rating
- **SearchBar**: Custom search input with clear functionality
- **MovieSection**: Horizontal scrollable movie list with section title

## Design Highlights

- **Dark Theme**: Premium dark interface for streaming platforms
- **Color Scheme**: Purple accents with white text on grey background
- **Typography**: Clear hierarchy with bold titles and readable body text
- **Spacing**: Proper padding and margins for visual clarity
- **Interactive Elements**: Buttons for download, watchlist, and share actions

## Future Enhancements

- Integration with real movie database API (TMDB, etc.)
- User authentication and account management
- Streaming video playback
- Download management
- Offline viewing
- User ratings and reviews
- Personalized recommendations
- Payment integration for premium content

## Development Timeline

This app was developed following Flutter best practices from Practical-1 to Practical-6, covering:
- Widgets and Layouts
- State Management
- Navigation
- UI Design Patterns
- Data Handling

## License

This project is for educational purposes.
