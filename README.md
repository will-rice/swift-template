# Swift Template

A SwiftUI app template for iPhone, iPad and Mac with modern tooling.

## Features

- 📱 One SwiftUI app for iOS 26+ and macOS 26+
- 🔒 Swift 6 language mode with approachable concurrency
- 🧹 Code quality tools (swift-format, pre-commit, warnings as errors)
- 🧪 Testing with Swift Testing

## Quick Start

### 1. Install the tools

Install [Xcode 27](https://developer.apple.com/xcode/) and make it the active developer directory:

```bash
sudo xcode-select -s /Applications/Xcode.app
```

Install [uv](https://docs.astral.sh/uv/), then pre-commit:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
uv tool install pre-commit
```

### 2. Use this template for a new project

1. Click **Use this template** on GitHub and clone your new repository
2. Rename the app, using your app's name in place of `YourApp` (letters and digits only):

   ```bash
   git grep -lz Template -- '*.swift' '*.pbxproj' '*.xcscheme' .pre-commit-config.yaml .github/workflows | xargs -0 sed -i '' 's/Template/YourApp/g'
   git mv Template/TemplateApp.swift Template/YourAppApp.swift
   git mv Template YourApp
   git mv TemplateTests YourAppTests
   git mv Template.xcodeproj/xcshareddata/xcschemes/Template.xcscheme Template.xcodeproj/xcshareddata/xcschemes/YourApp.xcscheme
   git mv Template.xcodeproj YourApp.xcodeproj
   ```
3. Open the project in Xcode. Under **Signing & Capabilities**, choose your team and change the bundle identifier from `io.github.will-rice.template`
4. Add your app icon to `Assets.xcassets`

### 3. Install pre-commit hooks

```bash
pre-commit install
```

## Development

### Running the App

Open `Template.xcodeproj` in Xcode, choose a Mac, iPhone or iPad, and press **Run**.

### Running Tests

```bash
xcodebuild test -project Template.xcodeproj -scheme Template -destination platform=macOS
```

### Linting and Formatting

```bash
xcrun swift-format lint --strict --recursive Template TemplateTests
xcrun swift-format format --in-place --recursive Template TemplateTests
```

### Pre-commit Hooks

Pre-commit hooks will automatically run on every commit to ensure code quality. To run manually:

```bash
pre-commit run --all-files
```

## Project Structure

```
swift-template/
├── Template/                # App code and assets
├── TemplateTests/           # Test files
├── Template.xcodeproj/      # Xcode project
├── .swift-format            # Formatter and linter rules
├── .pre-commit-config.yaml  # Pre-commit hooks
└── README.md                # This file
```

Xcode picks up files added to `Template/` and `TemplateTests/` automatically.

## License

See [LICENSE](LICENSE) file for details.
