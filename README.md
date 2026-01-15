# SPORTIF - BMI Calculator

A beautifully designed Flutter application for calculating Body Mass Index (BMI) with real-time results and categorized health feedback.

![Flutter](https://img.shields.io/badge/Flutter-3.9.2+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.9.2+-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## Features

✨ **Core Features:**
- 📊 Quick BMI calculation from height and weight inputs
- 🎨 Color-coded health categories (Underweight, Normal, Overweight)
- ✅ Real-time input validation
- 🌓 Dark mode support for comfortable viewing
- 📱 Cross-platform support (Android, iOS, Web, Windows, Linux, macOS)
- 🎯 Clean and intuitive Material Design UI

## Installation

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK (comes with Flutter)
- Android Studio, Xcode, or VS Code with Flutter extension

### Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/MOHAMEDALILAHMAR/BMI_Calculator.git
   cd bmi_calculator
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart              # App entry point with theme configuration
├── model/
│   └── bmi_result.dart    # BMI result model
└── screens/
    ├── homescreen.dart    # Home screen with navigation
    ├── input_screen.dart  # BMI input form
    └── result_screen.dart # Results display
```

## Usage

1. **Launch the app** and navigate to the input screen
2. **Enter your height** in centimeters
3. **Enter your weight** in kilograms
4. **Tap Calculate** to see your BMI result
5. **View results** with color-coded health category
6. **Toggle dark mode** in settings for comfortable viewing

## BMI Categories

- **Underweight:** BMI < 18.5 (Blue)
- **Normal Weight:** 18.5 ≤ BMI < 25 (Green)
- **Overweight/Obese:** BMI ≥ 25 (Red)

## Technologies Used

- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **Material Design** - UI design system
- **Provider** - State management (ready for integration)

## Testing

Run unit tests:
```bash
flutter test
```

## Building for Production

### Android:
```bash
flutter build apk
flutter build appbundle
```

### iOS:
```bash
flutter build ios
```

### Web:
```bash
flutter build web
```

## Contributing

Contributions are welcome! Feel free to submit pull requests or open issues for bugs and feature requests.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

**SPORTIF Development Team**

---

Made with ❤️ using Flutter

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
