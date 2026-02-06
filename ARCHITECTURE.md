# OTT Application - Code Architecture & Implementation Guide

## Table of Contents
1. Project Architecture
2. Component Breakdown
3. Data Flow
4. Widget Hierarchy
5. Navigation Structure
6. Features Implementation

---

## 1. Project Architecture

### MVC-like Pattern
The application follows a modified MVC pattern:

```
Models (Data Layer)
    ↓
Data/Services (Business Logic)
    ↓
Screens (Presentation/View Layer)
    ↓
Widgets (UI Components)
```

### Directory Structure

```
lib/
├── main.dart                           # App initialization and main layout
├── models/
│   └── movie.dart                      # Movie data model
├── screens/
│   ├── home_screen.dart               # Home with trending/coming soon
│   ├── movie_detail_screen.dart       # Movie detail view
│   ├── sports_screen.dart             # Sports content area
│   ├── live_screen.dart               # Live streaming area
│   ├── my_list_screen.dart            # Watchlist view
│   └── profile_screen.dart            # User profile
├── widgets/
│   ├── movie_tile.dart                # Movie card component
│   ├── search_bar.dart                # Search input component
│   └── movie_section.dart             # Section with scrollable list
└── data/
    └── movie_data.dart                # Mock database & services
```

---

## 2. Component Breakdown

### A. Models Layer

#### Movie Model
```dart
// lib/models/movie.dart
class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String backdropUrl;
  final String description;
  final String genre;
  final double rating;
  final String director;
  final String screenplay;
  final String production;
  final List<String> cast;
  final String duration;
}
```

**Purpose**: Defines the data structure for movies
**Usage**: Used throughout the app to pass movie data between screens

### B. Data Layer

#### MovieData Service
```dart
// lib/data/movie_data.dart
class MovieData {
  static final List<Movie> trendingMovies = [...];
  static final List<Movie> comingSoonMovies = [...];
  static final List<Movie> bestForKidsMovies = [...];
  static final List<Movie> relatedVideos = [...];
  
  static List<Movie> searchMovies(String query) {
    // Search implementation
  }
}
```

**Purpose**: Provides mock data and business logic
**Methods**:
- `trendingMovies`: Get trending content
- `comingSoonMovies`: Get upcoming content
- `bestForKidsMovies`: Get kids content
- `searchMovies(String)`: Search across all movies

### C. Widgets Layer

#### 1. MovieTile Widget
```dart
// lib/widgets/movie_tile.dart
class MovieTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  
  // Features:
  // - Displays movie poster with gradient overlay
  // - Shows movie title, genre, and rating
  // - Play button overlay
  // - Rounded corners and shadow
}
```

**Features**:
- Movie poster image
- Title and genre display
- Star rating indicator
- Play button overlay
- Tap handler for navigation

#### 2. SearchBar Widget
```dart
// lib/widgets/search_bar.dart
class SearchBar extends StatefulWidget {
  final Function(String) onSearch;
  final Function() onClear;
  
  // Features:
  // - Text input field
  // - Search icon
  // - Clear button
  // - Callbacks for search/clear
}
```

**Features**:
- Text input for search query
- Search icon
- Clear button
- Real-time search callbacks
- Dark theme styling

#### 3. MovieSection Widget
```dart
// lib/widgets/movie_section.dart
class MovieSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final Function(Movie) onMovieTap;
  
  // Features:
  // - Section title with "See All" link
  // - Horizontal scrollable movie list
  // - Uses MovieTile for each item
}
```

**Features**:
- Section header with "See All" link
- Horizontal scrollable list
- Movie tiles with padding
- Tap handlers for navigation

---

## 3. Screens Layer

### A. HomeScreen
```dart
// lib/screens/home_screen.dart
class HomeScreen extends StatefulWidget {
  // State:
  // - searchResults: List of filtered movies
  // - isSearching: Boolean for search mode
  
  // Methods:
  // - _handleSearch(): Filter movies based on query
  // - _handleClear(): Clear search results
  // - _navigateToMovieDetail(): Push detail screen
}
```

**Features**:
- SliverAppBar for header
- SearchBar integration
- Conditional rendering (search vs normal)
- Multiple MovieSections
- GridView for search results

### B. MovieDetailScreen
```dart
// lib/screens/movie_detail_screen.dart
class MovieDetailScreen extends StatefulWidget {
  final Movie movie;
  
  // State:
  // - isWatchlisted: Toggle watchlist status
  
  // UI Sections:
  // - Backdrop with play button
  // - Movie title and metadata
  // - Action buttons (Watchlist, Share, Download)
  // - About section with description
  // - Creator information (Director, Screenplay, Production)
  // - Cast list
  // - Related videos
}
```

**Features**:
- FlexibleSpaceBar for expanded hero effect
- Movie information display
- Interactive action buttons
- Cast carousel
- Related content carousel

### C. Navigation Screens
- **SportsScreen**: Placeholder with icon and text
- **LiveScreen**: Placeholder for live content
- **MyListScreen**: Empty watchlist view
- **ProfileScreen**: User settings and options

---

## 4. Widget Hierarchy

```
OTTApp (MaterialApp)
    │
    └── MainScreen (Scaffold)
            │
            ├── Body (based on _selectedIndex)
            │   ├── HomeScreen
            │   │   └── CustomScrollView
            │   │       ├── SliverAppBar
            │   │       ├── SliverToBoxAdapter (SearchBar)
            │   │       └── SliverToBoxAdapter (MovieSections)
            │   │           ├── MovieSection (Trending)
            │   │           │   └── ListView
            │   │           │       └── MovieTile (x3)
            │   │           ├── MovieSection (Coming Soon)
            │   │           │   └── ListView
            │   │           │       └── MovieTile (x3)
            │   │           └── MovieSection (Best for Kids)
            │   │               └── ListView
            │   │                   └── MovieTile (x3)
            │   │
            │   ├── SportsScreen
            │   ├── LiveScreen
            │   ├── MyListScreen
            │   └── ProfileScreen
            │
            └── BottomNavigationBar
                ├── Home
                ├── Sports
                ├── Live
                ├── My List
                └── Profile
```

---

## 5. Navigation Structure

### Bottom Navigation
```dart
// lib/main.dart - MainScreen
_selectedIndex → determines which screen to display
_onItemTapped(int) → updates state and navigation
```

**Navigation Tabs**:
1. **Home**: HomeScreen - Browse content
2. **Sports**: SportsScreen - Sports content
3. **Live**: LiveScreen - Live streaming
4. **My List**: MyListScreen - Watchlist
5. **Profile**: ProfileScreen - User account

### Screen Navigation
```
HomeScreen
    ↓ (onTap movie)
MovieDetailScreen ← Shows detailed information
    ↓ (back button)
HomeScreen
```

---

## 6. Features Implementation

### A. Search Functionality

**Location**: HomeScreen._handleSearch()

```dart
void _handleSearch(String query) {
  if (query.isEmpty) {
    setState(() {
      isSearching = false;
      searchResults = [];
    });
  } else {
    setState(() {
      isSearching = true;
      searchResults = MovieData.searchMovies(query);
    });
  }
}
```

**Flow**:
1. User types in SearchBar
2. SearchBar calls onSearch callback
3. _handleSearch filters movies
4. UI switches to GridView with results

### B. Movie Details Display

**Location**: MovieDetailScreen

**Sections**:
1. **Backdrop**: High-res image with gradient
2. **Title & Metadata**: Genre, rating, duration
3. **Actions**: Watchlist, Share, Download buttons
4. **Description**: Movie synopsis
5. **Credits**: Director, screenplay, production
6. **Cast**: Carousel of cast members
7. **Related**: Recommended similar movies

### C. Watchlist Management

**Location**: MovieDetailScreen.isWatchlisted

```dart
OutlinedButton.icon(
  onPressed: () {
    setState(() {
      isWatchlisted = !isWatchlisted;
    });
  },
  icon: Icon(
    isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
  ),
  label: const Text('Watchlist'),
)
```

**Behavior**:
- Toggle watchlist status with icon feedback
- Button visual changes based on state
- Future: Save to persistent storage

---

## 7. Styling & Theming

### Color Palette
```dart
// Background
Colors.grey[900]  // Dark background

// Accents
Colors.purple[400]  // Primary accent
Colors.red          // CTA buttons
Colors.white        // Primary text
Colors.grey[300]    // Secondary text
Colors.grey[600]    // Tertiary text

// Icons
Colors.amber        // Ratings (stars)
```

### Typography
```dart
// Headings
fontSize: 24.0, fontWeight: FontWeight.bold

// Subheadings
fontSize: 18.0, fontWeight: FontWeight.bold

// Body Text
fontSize: 14.0

// Captions
fontSize: 12.0, fontWeight: FontWeight.w500
```

### Spacing
```dart
// Standard padding
EdgeInsets.all(16.0)
EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0)

// Standard margins
SizedBox(height: 8.0 to 40.0)

// Border radius
BorderRadius.circular(12.0)  // Cards
BorderRadius.circular(10.0)  // Input
BorderRadius.circular(4.0)   // Small elements
```

---

## 8. Data Flow Example

### Movie Browsing Flow
```
1. User opens app → MainScreen → HomeScreen
2. HomeScreen loads MovieData.trendingMovies
3. MovieSections render with MovieTiles
4. User taps MovieTile
5. MovieDetailScreen receives Movie object
6. Detail screen displays all information
7. User can interact (watchlist, share, etc.)
8. Back button returns to HomeScreen
```

### Search Flow
```
1. User types in SearchBar
2. onSearch callback triggered
3. _handleSearch calls MovieData.searchMovies()
4. Results returned and filtered
5. UI switches to GridView mode
6. Results displayed in 2-column grid
7. User taps result → MovieDetailScreen
```

---

## 9. Key Design Patterns

### StatelessWidget (Pure UI)
- MovieTile
- SearchBar (technically Stateful but could be Stateless)
- MovieSection
- SportsScreen, LiveScreen, etc.

### StatefulWidget (Interactive)
- HomeScreen (manages search state)
- MovieDetailScreen (manages watchlist state)
- MainScreen (manages navigation state)

### Provider Pattern (Future)
Currently using setState, can be upgraded to Provider for:
- Watchlist management
- User preferences
- App-wide settings

---

## 10. Performance Considerations

### Current Implementation
- Images loaded from network (placeholder URLs)
- No caching (would add http_cache_manager)
- No pagination (all data in memory)

### Optimization Opportunities
1. **Image Caching**: Add cached_network_image package
2. **Lazy Loading**: Implement pagination for large datasets
3. **State Management**: Migrate to Provider/Riverpod
4. **Build Optimization**: Use const constructors where possible

---

## 11. Future Enhancement Points

### Backend Integration
```dart
// Replace MovieData with API calls
Future<List<Movie>> fetchTrendingMovies() async {
  final response = await http.get('/api/movies/trending');
  return parseTrendingMovies(response.body);
}
```

### Authentication
```dart
// Add user login and authentication
class AuthService {
  Future<User> login(String email, String password) async { }
  Future<void> logout() async { }
}
```

### Video Playback
```dart
// Add video_player package
class VideoPlayerScreen extends StatefulWidget { }
```

---

## Conclusion

The OTT application demonstrates:
- ✅ Clean architecture with separation of concerns
- ✅ Reusable widget components
- ✅ Proper state management
- ✅ Professional UI/UX design
- ✅ Scalable structure for future enhancements
- ✅ Best practices in Flutter development
