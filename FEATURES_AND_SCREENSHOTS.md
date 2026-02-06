# OTT App - Features & Screenshots Guide

## 📱 Application Interface Overview

This guide describes the visual layout and features of each screen in the OTT streaming application.

---

## 🏠 Screen 1: Home Screen

### Layout Structure
```
┌─────────────────────────────────┐
│  Movies & Shows        [Search] │  ← AppBar
├─────────────────────────────────┤
│                                 │
│  [Search Input Field]           │  ← SearchBar
│                                 │
├─────────────────────────────────┤
│ TRENDING          [See All]     │  ← Section Title
│ ┌────────┐ ┌────────┐ ┌────────┐│
│ │ Movie1 │ │ Movie2 │ │ Movie3 ││  ← Movie Tiles (Horizontal Scroll)
│ │ ⏯️     │ │ ⏯️     │ │ ⏯️     ││
│ │ 8.4 ⭐ │ │ 7.8 ⭐ │ │ 8.7 ⭐ ││
│ └────────┘ └────────┘ └────────┘│
│                                 │
├─────────────────────────────────┤
│ COMING SOON       [See All]     │
│ ┌────────┐ ┌────────┐ ┌────────┐│
│ │ Movie4 │ │ Movie5 │ │ Movie6 ││
│ │ ⏯️     │ │ ⏯️     │ │ ⏯️     ││
│ │ 7.2 ⭐ │ │ 6.8 ⭐ │ │ 8.1 ⭐ ││
│ └────────┘ └────────┘ └────────┘│
│                                 │
├─────────────────────────────────┤
│ BEST FOR KIDS     [See All]     │
│ ┌────────┐ ┌────────┐ ┌────────┐│
│ │ Movie7 │ │ Movie8 │ │ Movie9 ││
│ │ ⏯️     │ │ ⏯️     │ │ ⏯️     ││
│ │ 8.2 ⭐ │ │ 7.4 ⭐ │ │ 8.5 ⭐ ││
│ └────────┘ └────────┘ └────────┘│
│                                 │
└─────────────────────────────────┘
  🏠 🏀 📺 📌 👤
```

### Features
- ✅ Multiple content sections with horizontal scrolling
- ✅ Real-time search capability
- ✅ Movie tiles with poster images
- ✅ Genre badges and star ratings
- ✅ Play button overlay on hover/long-press
- ✅ Smooth transitions and animations

### Interactive Elements
- Tap any movie tile → Open Movie Detail Screen
- Type in search box → Filter and display results
- Tap "See All" → View full section (future enhancement)
- Scroll horizontally → Browse more movies in section

---

## 📽️ Screen 2: Movie Detail Screen

### Layout Structure
```
┌─────────────────────────────────┐
│  ╱ Avengers: Endgame      [←]   │  ← Header with back button
├─────────────────────────────────┤
│                                 │
│  ┌─────────────────────────────┐│
│  │                             ││
│  │    [Movie Backdrop Image]   ││  ← Backdrop with gradient
│  │                             ││
│  │            ⏯️ (Red Button)  ││  ← Play button
│  └─────────────────────────────┘│
│                                 │
│ Avengers: Endgame               │  ← Title
│ Action | 3h 1m | 8.4 ⭐        │  ← Genre, Duration, Rating
│                                 │
│ ┌──────────┬──────────┬─────────┐│
│ │ 📌       │ 📤       │ ⬇️      ││  ← Action Buttons
│ │ Watchlist│ Share    │Download ││
│ └──────────┴──────────┴─────────┘│
│                                 │
├─────────────────────────────────┤
│ About this movie                │  ← About section
│ Avengers: Endgame is a 2019    │
│ American superhero film based   │
│ on the Marvel Comics superhero  │
│ team Avengers...                │
│                                 │
├─────────────────────────────────┤
│ Director                        │  ← Credits
│ Anthony & Russo                 │
│ Screenplay                      │
│ Christopher Markus              │
│ Production                      │
│ Kevin Feige                     │
│                                 │
├─────────────────────────────────┤
│ Cast                            │  ← Cast Section
│ ┌────┐ ┌────┐ ┌────┐ ┌────┐   │
│ │ RD │ │ CE │ │ MR │ │ CH │   │  ← Circle avatars with initials
│ │    │ │    │ │    │ │    │   │
│ │Robe│ │Chri│ │Mark│ │Chri│   │  ← Actor names
│ └────┘ └────┘ └────┘ └────┘   │
│                                 │
├─────────────────────────────────┤
│ Related Videos                  │  ← Related Content
│ ┌────────┐ ┌────────┐ ┌────────┐│
│ │ Iron   │ │Captain │ │Avengers││
│ │ Man    │ │America │ │        ││
│ │   ⏯️   │ │   ⏯️   │ │   ⏯️   ││
│ └────────┘ └────────┘ └────────┘│
│                                 │
└─────────────────────────────────┘
```

### Features
- ✅ Beautiful backdrop with gradient overlay
- ✅ Large play button for immediate action
- ✅ Complete movie metadata (genre, duration, rating)
- ✅ Detailed description
- ✅ Creator/crew information
- ✅ Cast carousel with avatars
- ✅ Related/recommended videos
- ✅ Watchlist toggle with visual feedback

### Interactive Elements
- Tap play button → Start video (future: video player)
- Tap Watchlist button → Toggle bookmark (icon changes)
- Tap Share button → Share movie
- Tap Download button → Download movie
- Scroll down → View more content
- Tap related video → Open that movie's detail screen
- Tap back button → Return to home screen

---

## 🔍 Screen 3: Search Results

### Layout Structure
```
┌─────────────────────────────────┐
│  Movies & Shows        [Search] │  ← AppBar
├─────────────────────────────────┤
│                                 │
│  [Search: Avengers        ✕]    │  ← SearchBar with query
│                                 │
├─────────────────────────────────┤
│ Search Results                  │
│                                 │
│ ┌──────────┐ ┌──────────┐       │
│ │ Avengers │ │ Avengers │       │  ← 2-Column Grid
│ │ Endgame  │ │ Infinity │       │
│ │ ⏯️       │ │ War      │       │
│ │ 8.4 ⭐   │ │ ⏯️       │       │
│ │          │ │ 8.4 ⭐   │       │
│ └──────────┘ └──────────┘       │
│                                 │
│ ┌──────────┐ ┌──────────┐       │
│ │ Avengers │ │ (more)   │       │
│ │          │ │          │       │
│ │ ⏯️       │ │          │       │
│ │ 8.0 ⭐   │ │          │       │
│ │          │ │          │       │
│ └──────────┘ └──────────┘       │
│                                 │
└─────────────────────────────────┘
```

### Features
- ✅ Clean 2-column grid layout
- ✅ Real-time filtering as user types
- ✅ Clear button to reset search
- ✅ Results update instantly
- ✅ Movie preview tiles in grid format

### Interactive Elements
- Tap any result → Open Movie Detail Screen
- Tap X in search box → Clear search and return to home
- Type to search → Dynamic filtering

---

## 🏀 Screen 4: Sports (Additional Tabs)

### Layout Structure
```
┌─────────────────────────────────┐
│  Sports                    [←]  │  ← AppBar
├─────────────────────────────────┤
│                                 │
│                                 │
│            🏀                   │  ← Placeholder icon
│                                 │
│     Sports Content              │  ← Message
│     Coming Soon                 │
│                                 │
│   Exciting sports events and    │  ← Description
│   content will be available     │
│   soon                          │
│                                 │
│                                 │
└─────────────────────────────────┘
```

**Similar Screens**: Live (📺), My List (📌), Profile (👤)

---

## Navigation Flow Chart

```
┌──────────────────┐
│   App Startup    │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│   MainScreen     │ (Manages bottom nav)
└────────┬─────────┘
         │
     ┌───┼───┬───┬─────┐
     │   │   │   │     │
     ▼   ▼   ▼   ▼     ▼
  Home Sports Live MyList Profile
     │   │   │    │     │
     │   │   │    │     └─ ProfileScreen
     │   │   │    └─ MyListScreen
     │   │   └─ LiveScreen
     │   └─ SportsScreen
     │
     ▼
┌─────────────────────┐
│  HomeScreen         │
├─────────────────────┤
│ - SearchBar         │
│ - MovieSections     │
│ - Search Results    │
└──────┬──────────────┘
       │
       ▼
    [Tap Movie]
       │
       ▼
┌──────────────────────┐
│ MovieDetailScreen    │
├──────────────────────┤
│ - Movie Info         │
│ - Cast Info          │
│ - Related Videos     │
└──────────────────────┘
```

---

## 🎨 Design System

### Color Palette
| Element | Color | Code |
|---------|-------|------|
| Background | Dark Grey | #212121 |
| Primary Accent | Purple | #9C27B0 |
| CTA Button | Red | #F44336 |
| Primary Text | White | #FFFFFF |
| Secondary Text | Light Grey | #BDBDBD |
| Tertiary Text | Grey | #757575 |
| Star Rating | Amber | #FFC107 |
| Section Divider | Dark Grey | #424242 |

### Typography
| Element | Font | Size | Weight |
|---------|------|------|--------|
| Page Title | Roboto | 24pt | Bold |
| Section Title | Roboto | 18pt | Bold |
| Body Text | Roboto | 14pt | Regular |
| Caption | Roboto | 12pt | Medium |
| Button | Roboto | 14pt | Bold |

### Spacing
| Element | Padding | Margin |
|---------|---------|--------|
| Screen | 16dp | - |
| Section | 12dp (V) | 8dp |
| Tile | 8dp | 8dp |
| Text | - | 4-8dp |

---

## 🎬 Sample Movie Details

### Avengers: Endgame (Featured)
- **ID**: 1
- **Title**: Avengers: Endgame
- **Genre**: Action
- **Rating**: 8.4 ⭐
- **Duration**: 3h 1m
- **Director**: Anthony & Russo
- **Screenplay**: Christopher Markus
- **Production**: Kevin Feige
- **Cast**: 
  - Robert Downey Jr.
  - Chris Evans
  - Mark Ruffalo
  - Chris Hemsworth
- **Description**: Avengers: Endgame is a 2019 American superhero film based on the Marvel Comics superhero team Avengers.

### Other Available Movies
- The Midnight Library (7.8 ⭐)
- Stranger Things (8.7 ⭐)
- Dora (7.2 ⭐)
- Black Widow (6.8 ⭐)
- Wednesday (8.1 ⭐)
- Inside Out (8.2 ⭐)
- Frozen (7.4 ⭐)
- The Lion King (8.5 ⭐)
- Iron Man (7.3 ⭐)
- Captain America (6.9 ⭐)
- The Avengers (8.0 ⭐)

---

## 🎯 User Interactions

### Gesture Support
| Gesture | Action | Screen |
|---------|--------|--------|
| Tap | Select/Navigate | All |
| Horizontal Swipe | Scroll sections | Home |
| Vertical Swipe | Scroll page | Detail |
| Long Press | (Future: Context menu) | Tiles |
| Pinch | (Future: Zoom) | Images |

### Button States
| State | Appearance | Example |
|-------|-----------|---------|
| Default | Outlined, grey border | Watchlist (not saved) |
| Active | Filled, purple bg | Watchlist (saved) |
| Disabled | Grey, low opacity | Download (complete) |
| Loading | Spinner animation | (Future) |

---

## 📊 Information Hierarchy

### Home Screen
1. **Primary**: Content sections (Trending, Coming Soon, etc.)
2. **Secondary**: Individual movie tiles
3. **Tertiary**: Movie metadata (rating, genre)

### Detail Screen
1. **Primary**: Movie backdrop and title
2. **Secondary**: Action buttons and description
3. **Tertiary**: Cast, crew, and related videos

### Search Screen
1. **Primary**: Search query
2. **Secondary**: Grid of results
3. **Tertiary**: Movie details within tiles

---

## 🚀 User Journey Examples

### Example 1: Browse and Watch
1. User opens app → Home Screen loads
2. Scrolls through Trending section
3. Sees "Avengers: Endgame" (8.4 ⭐)
4. Taps to open Movie Detail Screen
5. Views complete information
6. Taps play button → (future) Video player opens
7. Adds to watchlist by tapping bookmark

### Example 2: Search and Discover
1. User taps search bar on Home Screen
2. Types "Avengers" → Results appear instantly
3. Sees multiple Avengers movies in grid
4. Taps "The Avengers" (8.0 ⭐)
5. Reads description and cast
6. Shares with friend using Share button
7. Goes back to home screen

### Example 3: Navigate Sections
1. User opens app on Home Screen
2. Swipes down to see all sections
3. Taps profile icon → Profile Screen
4. Checks downloaded movies and settings
5. Taps My List → Watchlist with saved movies
6. Returns to Home to continue browsing

---

## ✨ Visual Polish

- **Rounded Corners**: 12dp on movie cards, 10dp on inputs
- **Shadows**: Subtle elevation on cards (4-8dp)
- **Gradients**: Dark to transparent on image overlays
- **Icons**: Material Design icons with proper sizing
- **Spacing**: Consistent 8dp, 16dp, 24dp spacing
- **Animations**: Smooth transitions between screens
- **Hover Effects**: Visual feedback on interactive elements

---

**Design Inspiration**: Netflix, Disney+, Amazon Prime Video
**Target Users**: Movie & TV show enthusiasts
**Device Support**: Android 5.0+, iOS 11.0+
**Screen Sizes**: Phones and Tablets (responsive design)
