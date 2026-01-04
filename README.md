# Markdown & TeX Renderer Comparison

A minimal, single-page Flutter app to compare **gpt_markdown** (ChatGPT-style markdown) and **flutter_tex** (TeX/LaTeX math) in real time. Includes a handy link to an HTML → Markdown converter for quick experiments.

## Features
- Side-by-side (or stacked on mobile) live preview of GPT-style markdown and TeX/LaTeX
- Real-time rendering powered by `AnimatedBuilder` and a shared `TextEditingController`
- Pure Flutter TeX rendering via `TeXWidget` (no webview)
- One-click launch to an external HTML → Markdown converter
- Clean, light-only Material 3 styling

## Live Preview

Visit the [live demo](https://gpt-markdown-flutter-tex-test.web.app/) to test the renderer in action.


## Tech Stack
- Flutter (Material 3)
- Packages: `gpt_markdown`, `flutter_tex`, `url_launcher`

## Requirements
- Flutter SDK (stable) matching the SDK constraint in `pubspec.yaml`
- Dart SDK per `pubspec.yaml`

## Getting Started
```bash
flutter pub get
```

### Run on device/emulator
```bash
flutter run -d <device_id>
```
Use `flutter devices` to list targets.

### Run on web (debug)
```bash
flutter run -d chrome
```

### Build for release
- Android APK: `flutter build apk`
- Web: `flutter build web`

## Usage
1) Type Markdown or TeX in the editor at the bottom.
2) Left pane: rendered by `GptMarkdown`.
3) Right pane: rendered by `TeXWidget` (pure Flutter TeX2SVG path).
4) AppBar action: opens the HTML → Markdown converter in a new tab/window.

## Architecture Notes
- Single-screen layout (`RendererComparisonPage`) with responsive split/stacked panels.
- `AnimatedBuilder` listens to the shared `_controller` for instant updates—no `setState` needed for the previews.
- TeX rendering uses `TeXRenderingServer.start()` during `main()` initialization.

## Testing
- Widget test stub exists in `test/widget_test.dart` (still the default counter test). Update it to reflect the renderer UI before relying on it.
- Run all tests: `flutter test`

## Troubleshooting
- If TeX does not render, ensure `TeXRenderingServer.start()` is called before `runApp` (already done in `main.dart`).
- Web: the link opener uses `url_launcher` with platform-default mode and opens in a new tab.

## License
This project is published publicly on GitHub; choose and add a license file as needed (e.g., MIT). Currently no license is specified.
# live-testing-gpt_markdown_and_flutter_tex
