# 🏃‍♂️ BMI Calculator - Flutter

A beautiful, responsive BMI (Body Mass Index) calculator built with Flutter that works seamlessly across all devices - mobile, tablet, and desktop.

## ✨ Features

- 🎨 **Modern Dark UI** - Sleek and professional design
- 📱 **Fully Responsive** - Adapts to all screen sizes (mobile to 1920x1080)
- ⚡ **Real-time Calculation** - Instant BMI results
- 🔄 **Interactive Controls** - Smooth sliders and buttons
- 🌐 **Cross-Platform** - Works on Android, iOS, and Web
- 📊 **BMI Categories** - Clear health status interpretation

## 🚀 Screenshots

### Mobile View
*Clean and intuitive interface optimized for mobile devices*

### Desktop/Web View
*Responsive layout that scales beautifully on larger screens*

## 🛠️ Technologies Used

- **Flutter** - UI framework
- **Dart** - Programming language
- **Font Awesome Flutter** - Beautiful icons
- **MediaQuery** - Responsive design implementation

## 📋 BMI Categories

| BMI Range | Category | Health Status |
|-----------|----------|---------------|
| < 18.5 | Underweight | Below normal weight |
| 18.5 - 24.9 | Normal | Healthy weight range |
| 25.0 - 29.9 | Overweight | Above normal weight |
| ≥ 30.0 | Obese | Significantly above normal |

## 🏗️ Project Structure

```
lib/
├── main.dart              # App entry point
├── input_page.dart        # Main calculator interface
├── calculateBMI.dart      # Results display page
├── calculatorbrain.dart   # BMI calculation logic
├── containerbutton.dart   # Custom button component
├── buttons.dart           # Reusable button widget
├── floatingbuttons.dart   # Floating action buttons
└── constants.dart         # App constants and styles
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.4.4)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/abdullahjave/BMI-Calculator-using-Flutter.git
   cd BMI-Calculator-using-Flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For mobile/emulator
   flutter run
   
   # For web
   flutter run -d chrome
   ```

## 📱 Responsive Design Features

- **Adaptive Layouts** - UI adjusts based on screen width
- **Scalable Text** - Font sizes scale with screen dimensions
- **Flexible Spacing** - Margins and padding adapt to device size
- **Overflow Prevention** - SingleChildScrollView prevents UI overflow
- **Cross-Platform Icons** - Consistent iconography across devices

## 🎯 Key Components

### Gender Selection
Interactive cards for male/female selection with visual feedback

### Height Slider
Smooth slider control for height input (140-280 cm)

### Weight & Age Controls
Increment/decrement buttons with real-time updates

### Calculate Button
Prominent action button leading to results

## 🔧 Technical Highlights

- **MediaQuery Integration** - Dynamic sizing based on screen dimensions
- **Flexible Widgets** - Prevents overflow with proper constraint handling
- **State Management** - Efficient setState implementation
- **Navigation** - Smooth page transitions
- **Theme Consistency** - Dark theme throughout the app

## 🌟 Future Enhancements

- [ ] BMI history tracking
- [ ] Multiple unit systems (Imperial/Metric)
- [ ] Health tips and recommendations
- [ ] Data export functionality
- [ ] Animations and micro-interactions

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Developer

**Abdullah Javed**
- GitHub: [@abdullahjave](https://github.com/abdullahjave)
- LinkedIn: [Connect with me](https://linkedin.com/in/abdullahjave)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Font Awesome for beautiful icons
- The Flutter community for inspiration and support

---

⭐ **Star this repo if you found it helpful!** ⭐

*Built with ❤️ using Flutter*