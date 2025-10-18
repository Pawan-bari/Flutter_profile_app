
# Profile Explorer App 🔍

A beautiful Flutter mobile application that displays random user profiles with MVVM architecture, featuring smooth animations, hero transitions, and a modern UI design.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## 📱 Features

### Core Features
✅ **Grid Layout** - Beautiful 2-column grid displaying 20 random user profiles  
✅ **Profile Details** - Detailed view with full user information  
✅ **Like/Unlike Sync** - Like status synchronized across all screens  
✅ **Hero Animations** - Smooth image transitions between screens  
✅ **Heart Icon Animation** - Animated like/unlike with scale effect  
✅ **Country Filter** - Filter profiles by country dropdown  
✅ **Pull to Refresh** - Swipe down to reload fresh profiles  
✅ **Loading States** - Shimmer skeleton loading animation  
✅ **Error Handling** - User-friendly error messages with retry option  
✅ **High-Quality Images** - Crystal clear, cached images  

### Technical Features
- **MVVM Architecture** - Clean separation of concerns
- **Provider State Management** - Reactive state updates
- **Repository Pattern** - Abstracted data layer
- **Responsive Design** - Adapts to different screen sizes
- **Dark Theme** - Beautiful dark UI for home screen

## 🏗️ Architecture

This app follows **MVVM (Model-View-ViewModel)** architecture pattern:

```

lib/
├── data/                          \# Data Layer
│   ├── models/
│   │   └── user_model.dart       \# Data models
│   ├── services/
│   │   └── api_service.dart      \# API client
│   └── repositories/
│       └── user_repository.dart  \# Repository pattern
├── presentation/                  \# Presentation Layer
│   ├── providers/
│   │   └── user_provider.dart    \# ViewModel (Provider)
│   ├── screens/
│   │   ├── home_screen.dart      \# Home grid view
│   │   └── profile_detail_screen.dart  \# Detail view
│   └── widgets/
│       ├── user_card.dart        \# Profile card widget
│       ├── loading_grid.dart     \# Loading skeleton
│       ├── error_widget.dart     \# Error display
│       └── filter_dropdown.dart  \# Country filter
└── main.dart                      \# App entry point

```

### Architecture Layers

**Model (Data Layer)**
- Handles API communication via `ApiService`
- Data models matching API response (`UserModel`)
- Repository for data abstraction

**View (Presentation Layer)**
- UI screens: `HomeScreen` and `ProfileDetailScreen`
- Reusable widgets: `UserCard`, `LoadingGrid`, etc.
- Uses `Consumer<UserProvider>` to listen to state changes

**ViewModel (Business Logic)**
- `UserProvider` extends `ChangeNotifier`
- Manages app state: users list, like status, filters
- Methods: `fetchUsers()`, `toggleLike()`, `filterByCountry()`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android/iOS emulator or physical device

### Installation

1. **Clone the repository**
```

git clone https://github.com/Pawan-bari/Flutter_profile_app.git
cd profile_explorer

```

2. **Install dependencies**
```

flutter pub get

```

3. **Add permissions**

**Android** - `android/app/src/main/AndroidManifest.xml`:
```

   <uses-permission android:name="android.permission.INTERNET" />
<application
android:enableOnBackInvokedCallback="true"
...>

```

**iOS** - `ios/Runner/Info.plist`:
```

<key>NSAppTransportSecurity</key>
<dict>
<key>NSAllowsArbitraryLoads</key>
<true/>
</dict>

```

4. **Run the app**
```

flutter run

```

### Running on Different Platforms

**Android:**
```

flutter run -d android

```

**iOS (macOS only):**
```

flutter run -d ios

```

**Web:**
```

flutter run -d chrome

```

## 📦 Dependencies

```

dependencies:
flutter:
sdk: flutter
provider: ^6.1.1              \# State management
http: ^1.1.2                  \# HTTP client
cached_network_image: ^3.3.0 \# Image caching
shimmer: ^3.0.0               \# Loading animation

```

## 🎨 Design

The app features a modern, clean design with:
- **White theme** for home screen with gradient overlays
- **White cards** with rounded corners and notched design
- **Smooth animations** including Hero transitions
- **High-quality images** with proper caching
- **Responsive layout** adapting to screen sizes

## 🌐 API

**Endpoint:** `https://randomuser.me/api/?results=20`

**Documentation:** [RandomUser.me](https://randomuser.me/documentation)

**Key fields used:**
- `name.first` - User's first name
- `picture.large` - High-quality profile image
- `dob.age` - User's age
- `location.city` - User's city
- `location.country` - User's country
- `email` - Unique identifier



## ✨ Key Features Implementation

### 1. Like/Unlike Synchronization
The like status is managed in `UserProvider` and automatically syncs across screens using Provider's `notifyListeners()`.

### 2. Hero Animation
Images have matching Hero tags (`profile_${email}`) for smooth transitions:
```

Hero(
tag: 'profile_\${user.email}',
child: Image.network(user.picture.large),
)

```

### 3. Country Filter
Dropdown menu extracts unique countries and filters the user list reactively.

### 4. High-Quality Images
Images use these settings for crystal-clear display:
```

CachedNetworkImage(
filterQuality: FilterQuality.high,
maxHeightDiskCache: 1500,
memCacheHeight: 1200,
)

```

## 🧪 Testing

Run tests:
```

flutter test

```

Run with coverage:
```

flutter test --coverage

```

## 🔧 Troubleshooting

### Common Issues

**1. Images not loading**
- Check internet connection
- Verify permissions in AndroidManifest.xml and Info.plist

**2. Build errors**
```

flutter clean
flutter pub get
flutter run

```

**3. Gradle errors (Android)**
```

cd android
./gradlew clean
cd ..

```

## 📝 Project Structure Details

### State Management Flow

```

User Action → View
↓
UserProvider (ViewModel)
↓
UserRepository
↓
ApiService
↓
RandomUser API
↓
State Update (notifyListeners)
↓
UI Rebuild

```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Code Style
- Follow Dart style guide
- Use `flutter analyze` before committing
- Format code: `dart format .`
- Write meaningful commit messages

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Pawan Bari**
- GitHub: [@Pawan-bari](https://github.com/Pawan-bari)

## 🙏 Acknowledgments

- [RandomUser.me](https://randomuser.me) - Free API for random user data
- [Flutter](https://flutter.dev) - Amazing UI framework
- [Provider](https://pub.dev/packages/provider) - State management solution
- Design inspiration from modern dating apps

## 📊 Project Status

- ✅ Core features complete
- ✅ MVVM architecture implemented
- ✅ All bonus features added
- 🚧 Unit tests (in progress)
- 🚧 Widget tests (in progress)

## 🔮 Future Enhancements

- [ ] Add search functionality
- [ ] Implement local database for offline mode
- [ ] Add user authentication
- [ ] Include more profile details
- [ ] Add pagination for larger datasets
- [ ] Implement analytics
- [ ] Add localization support

## 📞 Support

For questions or issues, please:
- Open an issue on GitHub
- Email: your.email@example.com

---

**Made with ❤️ using Flutter**
```


