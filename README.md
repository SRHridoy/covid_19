# COVID-19 Tracker App 🌍

A beautiful and feature-rich COVID-19 tracking application built with Flutter. This app provides real-time COVID-19 statistics from around the world with an intuitive and modern user interface.

## 📖 Documentation

### 🇧🇩 [**বাংলা টিউটোরিয়াল (Bangla Tutorial)**](TUTORIAL_BANGLA.md)

একটি সম্পূর্ণ বাংলা টিউটোরিয়াল যেখানে প্রতিটি কনসেপ্ট গভীরভাবে ব্যাখ্যা করা হয়েছে। বিগিনার-ফ্রেন্ডলি এবং হাতে-কলমে শেখার জন্য পারফেক্ট!

**টিউটোরিয়ালে যা আছে:**

- ✅ স্প্ল্যাশ এনিমেশন তৈরির পদ্ধতি
- ✅ API কল এর বিস্তারিত ব্যাখ্যা
- ✅ Pie Chart দেখানোর কৌশল
- ✅ Search Filter কীভাবে কাজ করে
- ✅ Shimmer Effect এর পূর্ণ ব্যাখ্যা
- ✅ সব কোর কনসেপ্ট সহজ ভাষায়

---

## ✨ Features

- 🌍 **Global Statistics** - Real-time worldwide COVID-19 data
- 📊 **Pie Chart Visualization** - Beautiful data representation
- 🔍 **Country Search** - Search and filter countries easily
- 🎨 **Dark Theme** - Eye-friendly dark interface
- ✨ **Shimmer Effect** - Smooth loading animations
- 🎬 **Splash Animation** - Engaging rotating logo animation
- 📱 **Country Details** - Detailed statistics for each country

---

## 📸 Screenshots

<table>
  <tr>
    <td><img src="app_images/splash_screen.jpeg" width="200"/><br/><b>Splash Screen</b></td>
    <td><img src="app_images/world_stats_screen.jpeg" width="200"/><br/><b>World Statistics</b></td>
    <td><img src="app_images/country_list.jpeg" width="200"/><br/><b>Countries List</b></td>
    <td><img src="app_images/country_view.jpeg" width="200"/><br/><b>Country Details</b></td>
  </tr>
  <tr>
    <td><img src="app_images/loading.jpeg" width="200"/><br/><b>Loading Animation</b></td>
    <td><img src="app_images/country_shimmer.jpeg" width="200"/><br/><b>Shimmer Effect</b></td>
    <td><img src="app_images/filter.jpeg" width="200"/><br/><b>Search Filter</b></td>
    <td><img src="app_images/filter_view.jpeg" width="200"/><br/><b>Filtered Results</b></td>
  </tr>
</table>

---

## 🎥 Video Demo

Watch the app in action:

[![COVID-19 Tracker App Demo](https://img.youtube.com/vi/_gI5GVfvnoA/0.jpg)](https://youtube.com/shorts/_gI5GVfvnoA?feature=share)

**[▶️ Watch on YouTube Shorts](https://youtube.com/shorts/_gI5GVfvnoA?feature=share)**

---

## 🛠️ Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **API:** [disease.sh](https://disease.sh/)
- **State Management:** StatefulWidget
- **Architecture:** MVC Pattern

### 📦 Packages Used

```yaml
dependencies:
    http: ^1.6.0 # API calls
    pie_chart: ^5.4.0 # Pie chart visualization
    flutter_spinkit: ^5.2.2 # Loading animations
    shimmer: ^3.0.0 # Shimmer loading effect
```

---

## 📱 App Structure

```
lib/
├── main.dart                    # App entry point
├── consts/
│   └── colors.dart             # Color definitions
├── Models/
│   └── WorldStatsModel.dart    # Data model
├── Services/
│   ├── stats_services.dart     # API service layer
│   └── Utilities/
│       └── app_url.dart        # API endpoints
├── reusable_widgets/
│   └── reuseable_row.dart      # Reusable widgets
└── View/
    ├── splash_screen.dart      # Splash screen with animation
    ├── world_stats.dart        # World statistics screen
    ├── countries_list.dart     # Countries list with search
    └── details_screen.dart     # Country details screen
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (^3.10.8)
- Dart SDK (^3.10.8)
- Android Studio / VS Code
- Android Emulator / iOS Simulator / Physical Device

### Installation

1. **Clone the repository**

```bash
git clone <repository-url>
cd covid_19
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Run the app**

```bash
flutter run
```

### Build APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

---

## 🎯 Key Concepts Implemented

### 1. **Splash Screen Animation** 🎬

- Custom rotating animation using `AnimationController`
- Auto-navigation with `Timer`
- `TickerProviderStateMixin` for smooth animations

### 2. **API Integration** 🌐

- Asynchronous HTTP calls using `http` package
- JSON parsing and error handling
- Model-based data structure

### 3. **FutureBuilder** ⏳

- Handling different connection states
- Loading, error, and success states
- Async data rendering

### 4. **Search Functionality** 🔍

- Real-time search filtering
- Case-insensitive search
- `TextEditingController` for input management

### 5. **Shimmer Effect** ✨

- Beautiful loading placeholders
- Smooth shimmer animations
- Better user experience during data loading

### 6. **Pie Chart** 📊

- Data visualization with `pie_chart` package
- Percentage-based display
- Color-coded categories

### 7. **Navigation** 🧭

- `Navigator.push()` and `Navigator.pop()`
- Passing data between screens
- Material page transitions

---

## 🔌 API Endpoints

**Base URL:** `https://disease.sh/v3/covid-19/`

1. **World Statistics**
    - Endpoint: `/all`
    - Method: GET
    - Returns: Global COVID-19 statistics

2. **Countries List**
    - Endpoint: `/countries`
    - Method: GET
    - Returns: Array of all countries with statistics

---

## 📊 Data Flow

```
1. App Launch
   ↓
2. Splash Screen (5 seconds animation)
   ↓
3. World Stats Screen
   - Fetch global data from API
   - Display loading spinner
   - Show pie chart and statistics
   ↓
4. Navigate to Countries List
   - Fetch all countries data
   - Display shimmer effect while loading
   - Show searchable list
   ↓
5. Select Country
   ↓
6. Details Screen
   - Display country-specific data
```

---

## 🎨 Color Scheme

```dart
Primary Colors:
- Blue: #4285F4 (Total Cases)
- Green: #1aa260 (Recovered)
- Orange: #de5246 (Deaths)

Theme:
- Dark Mode with Material Design
```

---

## 💡 Learning Highlights

### For Beginners:

- ✅ Basic Flutter widgets
- ✅ StatefulWidget vs StatelessWidget
- ✅ API calls in Flutter
- ✅ ListView.builder
- ✅ Navigation basics

### For Intermediate:

- ✅ Animation controllers
- ✅ FutureBuilder patterns
- ✅ Data models and JSON parsing
- ✅ TextEditingController
- ✅ Reusable widget creation
- ✅ Error handling

### For Advanced:

- ✅ Custom animations
- ✅ Third-party package integration
- ✅ Shimmer effect implementation
- ✅ State management patterns
- ✅ MVC architecture

---

## 🐛 Troubleshooting

### Common Issues:

1. **API not working**
    - Check internet connection
    - Verify API is accessible
    - Check API response format

2. **Shimmer not showing**
    - Ensure `shimmer` package is installed
    - Run `flutter pub get`

3. **Build errors**
    - Clean build: `flutter clean`
    - Get packages: `flutter pub get`
    - Rebuild: `flutter run`

---

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [disease.sh API Docs](https://disease.sh/docs/)
- [Material Design Guidelines](https://material.io/design)

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

---

## 📄 License

This project is open source and available under the MIT License.

---

## 👨‍💻 Author

**Flutter Developer**

- GitHub: [@SRHridoy]
- Email: sohanurrahmanhridoy007@gmail.com

---

## 🙏 Acknowledgments

- API provided by [disease.sh](https://disease.sh/)
- Flutter team for the amazing framework
- All package developers

---

## 📈 Future Enhancements

- [ ] Add more chart types (Bar, Line)
- [ ] Historical data tracking
- [ ] Vaccination statistics
- [ ] Push notifications
- [ ] Offline data caching
- [ ] Multiple language support
- [ ] Share functionality
- [ ] Favorite countries

---

## 🌟 Show Your Support

Give a ⭐️ if this project helped you learn Flutter!

---

**Happy Coding! 🚀**

_Last Updated: February 2026_
