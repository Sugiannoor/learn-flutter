# Gojek Clone - Flutter App

Clone aplikasi Gojek yang dibuat dengan Flutter, dilengkapi dengan **Draggable Floating Widget** untuk menampilkan promo yang persisten di semua halaman.

## 🎯 Fitur Utama

### 1. **Gojek Clone UI**

- ✅ Homepage dengan design mirip Gojek
- ✅ GoPay balance card dengan quick actions
- ✅ Services grid (GoRide, GoCar, GoFood, GoSend, dll)
- ✅ Promo section dengan horizontal scroll
- ✅ Search bar untuk mencari layanan

### 2. **Draggable Floating Widget** 🌟

Fitur unik yang memungkinkan widget promo bisa:

- **Dipindah-pindahkan** seperti Messenger chat head
- **Muncul di semua halaman** (persistent across pages)
- **Expand/Collapse** untuk melihat detail promo
- **Swipe** untuk cycle through multiple promos
- **Toggle visibility** dari promo section

### 3. **Bottom Navigation**

- Tab navigation untuk switch antara Gojek, Dashboard, dan Settings
- State preserved ketika pindah tab

### 4. **Theme Management**

- Light/Dark/System theme mode
- Custom color palette dan text styles

## 🏗️ Arsitektur & Structure

```
lib/
├── main.dart                          # Entry point
├── app.dart                           # Root app with providers & routing
│
├── models/                            # Data models
│   ├── gojek_service.dart            # Model untuk layanan Gojek
│   └── promo_model.dart              # Model untuk promo/diskon
│
├── providers/                         # State management dengan Provider
│   ├── theme_provider.dart           # Theme state
│   └── floating_promo_provider.dart  # Floating widget state
│
├── widgets/                           # Reusable widgets
│   └── draggable_floating_promo.dart # Draggable floating widget
│
├── pages/
│   ├── gojek/
│   │   └── gojek_home_page.dart      # Gojek clone homepage
│   ├── navigation/
│   │   └── main_navigation.dart      # Bottom navigation
│   ├── dashboard/
│   │   └── dashboard_page.dart       # Dashboard page
│   └── settings/
│       └── settings_page.dart        # Settings page
│
└── theme/                             # Theme configuration
    ├── app_colors.dart
    ├── app_text_styles.dart
    ├── light_theme.dart
    ├── dark_theme.dart
    └── theme.dart
```

## 📱 Cara Menggunakan Floating Widget

### Sebagai User:

1. **Collapse mode**: Widget muncul sebagai badge kecil dengan icon promo
2. **Tap** untuk expand dan lihat detail promo
3. **Drag** widget ke posisi manapun di screen
4. **Swipe indicator dots** untuk cycle through promos
5. **Tap "Gunakan"** untuk copy kode promo
6. **Tap X** untuk collapse kembali
7. **Toggle visibility** dari promo section di homepage

### Sebagai Developer:

```dart
// 1. Access provider
final promoProvider = context.read<FloatingPromoProvider>();

// 2. Show/Hide widget
promoProvider.show();
promoProvider.hide();
promoProvider.toggleVisibility();

// 3. Set promo content
promoProvider.setPromo(myPromo);

// 4. Expand/Collapse
promoProvider.expand();
promoProvider.collapse();

// 5. Update position programmatically
promoProvider.updatePosition(Offset(100, 200));

// 6. Cycle to next promo
promoProvider.nextPromo();
```

## 🎨 Analogi dengan React.js

Bagi developer React.js, berikut analogi konsep yang digunakan:

| Flutter              | React.js                                     |
| -------------------- | -------------------------------------------- |
| `Provider`           | Context API / Redux                          |
| `ChangeNotifier`     | useState + useReducer                        |
| `Consumer<T>`        | useContext hook                              |
| `context.watch<T>()` | useContext + auto re-render                  |
| `context.read<T>()`  | useContext (no re-render)                    |
| `Stack`              | position: absolute in CSS                    |
| `Positioned`         | top/left/right/bottom in CSS                 |
| `Draggable`          | react-draggable library                      |
| `AnimatedContainer`  | CSS transitions                              |
| `IndexedStack`       | Conditional rendering dengan preserved state |

### Floating Widget Pattern:

**React.js dengan Portals:**

```jsx
// React
const FloatingWidget = () => {
  const [position, setPosition] = useState({ x: 20, y: 100 });

  return ReactDOM.createPortal(
    <Draggable
      position={position}
      onDrag={(e, data) => setPosition({ x: data.x, y: data.y })}
    >
      <div className="floating-widget">...</div>
    </Draggable>,
    document.body
  );
};
```

**Flutter dengan Stack + Positioned:**

```dart
// Flutter
Stack(
  children: [
    MainContent(),
    Positioned(
      left: position.dx,
      top: position.dy,
      child: Draggable(
        onDragEnd: (details) => updatePosition(details.offset),
        child: FloatingWidget(),
      ),
    ),
  ],
)
```

## 🚀 Cara Menambahkan Floating Widget ke Page Lain

Karena floating widget sudah ada di **root level** (`AppWithFloatingWidget`), widget ini **otomatis muncul di semua halaman**! Tidak perlu tambah kode apapun.

Jika ingin membuat halaman baru:

```dart
// 1. Buat halaman baru
class NewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Page')),
      body: Center(child: Text('Floating widget tetap muncul!')),
    );
  }
}

// 2. Tambahkan ke routing di app.dart
routes: {
  '/new-page': (context) => NewPage(),
}

// 3. Navigate
Navigator.pushNamed(context, '/new-page');

// Floating widget akan tetap muncul karena ada di Stack root level!
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.1 # State management
```

## 🎯 Key Features Explained

### 1. **Persistent Widget Across Pages**

Widget persisten dibuat dengan menempatkannya di **root level** aplikasi menggunakan `Stack`:

```dart
class AppWithFloatingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        MainNavigation(), // Semua halaman
        DraggableFloatingPromo(), // Floating widget di atas semua
      ],
    );
  }
}
```

### 2. **Draggable Implementation**

Menggunakan widget `Draggable` dengan constraint untuk tidak keluar screen:

```dart
Draggable(
  feedback: Widget(isDragging: true),
  onDragEnd: (details) {
    // Constrain to screen bounds
    double newX = details.offset.dx.clamp(0, screenWidth - widgetWidth);
    double newY = details.offset.dy.clamp(0, screenHeight - widgetHeight);
    provider.updatePosition(Offset(newX, newY));
  },
  child: YourWidget(),
)
```

### 3. **Expand/Collapse Animation**

Menggunakan `AnimatedContainer` untuk smooth transition:

```dart
AnimatedContainer(
  duration: Duration(milliseconds: 300),
  curve: Curves.easeInOut,
  width: isExpanded ? 280 : 60,
  height: isExpanded ? 140 : 60,
  // ...
)
```

### 4. **State Management dengan Provider**

```dart
// Provider setup di root
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => FloatingPromoProvider()),
    // ... other providers
  ],
  child: App(),
)

// Access in widgets
Consumer<FloatingPromoProvider>(
  builder: (context, provider, child) {
    return Widget(data: provider.currentPromo);
  },
)
```

## 🔥 Running the App

```bash
# 1. Install dependencies
flutter pub get

# 2. Run app
flutter run

# 3. Build for release
flutter build apk        # Android
flutter build ios        # iOS
flutter build web        # Web
```

## 💡 Tips & Best Practices

1. **State Management**: Provider cocok untuk simple-medium complexity. Untuk large app, pertimbangkan Riverpod/Bloc.

2. **Performance**: `IndexedStack` preserve state tapi consume memory. Untuk banyak halaman, gunakan route-based navigation.

3. **Draggable Bounds**: Selalu constraint drag position agar tidak keluar dari screen bounds.

4. **Animation**: Gunakan `AnimatedContainer` untuk simple transitions, `AnimatedBuilder` untuk complex animations.

5. **Theme**: Gunakan `context.watch<ThemeProvider>()` untuk auto rebuild saat theme berubah.

## 📚 Learn More

- [Flutter Provider Package](https://pub.dev/packages/provider)
- [Flutter Draggable Widget](https://api.flutter.dev/flutter/widgets/Draggable-class.html)
- [Flutter Stack Layout](https://api.flutter.dev/flutter/widgets/Stack-class.html)
- [Material Design 3](https://m3.material.io/)

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

---

**Happy Coding! 🚀**
