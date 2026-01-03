# Copilot Instructions for avijit_demo_live_conversion

## Project Overview
This is a Flutter demo application that renders markdown with GPT-style formatting and LaTeX/TeX mathematical expressions in real-time. The app combines two specialized rendering packages:
- `gpt_markdown` (v1.1.5) for ChatGPT-style markdown rendering
- `flutter_tex` (v5.1.10) for TeX/LaTeX mathematical notation

## Architecture & Design Patterns

### Single-Page Live Preview Architecture
- **Main UI Pattern**: The app uses a single-page design with a split view (ListView for preview + TextField for input)
- **State Management**: Uses `AnimatedBuilder` with `TextEditingController` for reactive updates - no complex state management needed
- **Real-time Rendering**: Both `GptMarkdown` and `TeXWidget` widgets listen to the same controller and update live as the user types

### Key Implementation Details
The main screen (`MyHomePage`) in [lib/main.dart](lib/main.dart) demonstrates:
```dart
AnimatedBuilder(
  animation: _controller,
  builder: (context, _) {
    return GptMarkdown(_controller.text, ...);
  },
)
```
This pattern allows widgets to rebuild automatically whenever the text field changes, without manual `setState` calls.

## Development Workflows

### Running the Application
```bash
flutter run -d <device_id>
```
Use `flutter devices` to list available devices. This project supports all platforms: Android, iOS, Web, Windows, Linux, macOS.

### Testing
- Tests are in `test/` directory
- Run tests: `flutter test`
- **Note**: Default `widget_test.dart` needs updating to match current UI (currently tests for a counter app that doesn't exist)

### Dependencies
- Install/update: `flutter pub get`
- Upgrade: `flutter pub upgrade`
- Check outdated: `flutter pub outdated`

## Project-Specific Conventions

### Material Design 3
The app uses Material 3 design system:
```dart
ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue)
```
Follow Material 3 guidelines when adding UI components.

### Multi-Package Rendering Strategy
When working with the dual-renderer setup:
1. `GptMarkdown` handles general markdown (lists, bold, italic, code blocks, etc.)
2. `TeXWidget` handles mathematical expressions (equations, formulas)
3. Both render the same input simultaneously for comprehensive preview
4. Both widgets should remain in the same `ListView` to maintain scroll sync

### TextField Configuration
The input field uses:
- `maxLines: null` for unlimited multi-line input
- `maxHeight: 300` constraint to prevent taking over the screen
- `OutlineInputBorder` for clear visual distinction

## Key Files & Directories

- [lib/main.dart](lib/main.dart) - Main application entry point and UI
- [pubspec.yaml](pubspec.yaml) - Dependencies and project configuration
- `test/` - Unit and widget tests (needs updating)
- Platform-specific directories: `android/`, `ios/`, `web/`, `windows/`, `linux/`, `macos/`

## Common Tasks

### Adding New Packages
1. Add to `pubspec.yaml` dependencies section
2. Run `flutter pub get`
3. Import in Dart files: `import 'package:package_name/package_name.dart';`

### Modifying UI
- All UI code is in [lib/main.dart](lib/main.dart) - single file application
- Use hot reload (`r` in terminal) for quick UI updates
- Use hot restart (`R`) if you change the widget tree structure significantly

### Platform-Specific Configuration
- Android: `android/app/build.gradle.kts`
- iOS: `ios/Runner/Info.plist`
- Web: `web/index.html`
- Use Flutter's platform channels if native code integration is needed

## External Dependencies

### Critical Packages
- **gpt_markdown**: Handles GPT-style markdown rendering with custom styling
- **flutter_tex**: Renders mathematical notation using TeX/LaTeX syntax
- Both packages work independently but are displayed together for comprehensive preview

### SDK Requirements
- Dart SDK: ^3.10.4 (specified in pubspec.yaml)
- Flutter SDK: Latest stable (run `flutter doctor` to verify setup)

## Important Notes

- This is a **private package** (`publish_to: 'none'`) - not intended for pub.dev
- The app title "Flutter Demo Home Page" should be updated for production use
- Test file needs to be updated to match the current markdown/TeX preview functionality
- No assets are currently configured (images, fonts, etc.) but can be added via pubspec.yaml
