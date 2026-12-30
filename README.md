# Swift Template

A SwiftUI app template for iPhone, iPad and Mac with modern tooling.

## Features

- 📱 One SwiftUI app for iOS 26+ and macOS 26+
- 🔒 Swift 6 language mode with approachable concurrency
- 🧹 Code quality tools (swift-format, pre-commit, warnings as errors)
- 🧪 Testing with Swift Testing
- 🚀 Automatic versions, release notes and TestFlight uploads with semantic-release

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

## Releases

Every merge to `main` can ship itself: after the checks pass, [semantic-release](https://semantic-release.gitbook.io) picks the next version from the commit messages, tags it and publishes its notes on GitHub. CI then uploads the iPhone and iPad app to App Store Connect, where it appears in TestFlight. The Mac app is not uploaded.

| Commit message                          | Version        |
| --------------------------------------- | -------------- |
| `fix:` or `perf:`                       | 0.1.0 to 0.1.1 |
| `feat:`                                 | 0.1.0 to 0.2.0 |
| Contains `BREAKING CHANGE:`             | 0.1.0 to 1.0.0 |
| Anything else, such as `docs:` or `ci:` | No release     |

Save the first `BREAKING CHANGE:` for your App Store launch.

### Turn releases on

Releases stay off until you set `APP_STORE_CONNECT_KEY_ID` in the last step. You need a paid Apple Developer account and an app icon.

1. Replace `YOUR_TEAM_ID` in `ExportOptions.plist` with your team ID
2. [Register your bundle identifier](https://developer.apple.com/account/resources/identifiers/list), then create the app in [App Store Connect](https://appstoreconnect.apple.com/apps)
3. If your app uses encryption beyond what Apple's systems provide, change `ITSAppUsesNonExemptEncryption` in the build settings, which answers Apple's export question with no
4. Mark the first commit as version 0.0.0, so that your first release is 0.1.0 and not 1.0.0:

   ```bash
   git tag v0.0.0 "$(git rev-list --max-parents=0 HEAD)"
   git push origin v0.0.0
   ```
5. In App Store Connect, under **Users and Access > Integrations**, create a team key with the **Admin** role, which signing on CI needs. Download it and add it to your repository:

   ```bash
   gh secret set APP_STORE_CONNECT_PRIVATE_KEY < AuthKey_YOUR_KEY_ID.p8
   gh variable set APP_STORE_CONNECT_ISSUER_ID --body YOUR_ISSUER_ID
   gh variable set APP_STORE_CONNECT_KEY_ID --body YOUR_KEY_ID
   ```

## Project Structure

```
swift-template/
├── Template/                # App code and assets
├── TemplateTests/           # Test files
├── Template.xcodeproj/      # Xcode project
├── ExportOptions.plist      # How CI signs and uploads the app
├── .releaserc.json          # What semantic-release does
├── .swift-format            # Formatter and linter rules
├── .pre-commit-config.yaml  # Pre-commit hooks
└── README.md                # This file
```

Xcode picks up files added to `Template/` and `TemplateTests/` automatically.

## License

See [LICENSE](LICENSE) file for details.
