# SwiftUIComparisonSlider

[![Swift](https://img.shields.io/badge/Swift-5.9+-F05138?logo=swift&logoColor=white)](https://swift.org)
![iOS](https://img.shields.io/badge/iOS-17.0+-blue)
![macOS](https://img.shields.io/badge/macOS-14.0+-blue)
[![SPM](https://img.shields.io/badge/SPM-compatible-brightgreen)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![GitHub release](https://img.shields.io/github/v/release/wnifirami/SwiftUIComparisonSlider)](https://github.com/wnifirami/SwiftUIComparisonSlider/releases)
[![GitHub stars](https://img.shields.io/github/stars/wnifirami/SwiftUIComparisonSlider)](https://github.com/wnifirami/SwiftUIComparisonSlider/stargazers)

A lightweight, fully customizable **before-and-after comparison slider for SwiftUI**.

Compare images, designs, gradients, or any two SwiftUI views with an interactive drag gesture, smooth animations, and a flexible appearance configuration system.

Built with pure SwiftUI. Zero external dependencies.

## Preview

<p align="center">
  <img src="https://github.com/user-attachments/assets/2294358d-f085-4a67-80f1-6ca866f18321" width="30%" alt="SwiftUIComparisonSlider interactive before-and-after demo" />
</p>

## Features

- 🖼️ **Generic SwiftUI views** — compare any two views, not just images.
- 🎚️ **Interactive comparison** — smoothly reveal either side with a drag gesture.
- ✨ **Spring animations** — responsive drag handle that scales on press.
- 🎨 **Fully customizable** — configure colors, typography, spacing, and appearance.
- 🏷️ **Dynamic watermark labels** — customizable labels that fade near the edges.
- 👁️ **Flexible visibility** — independently show or hide the divider, handle, and labels.
- 🔄 **Reactive state** — control the slider position through a SwiftUI binding.
- 🎭 **Reusable presets** — create custom themes using configuration extensions.
- 📦 **Swift Package Manager** — straightforward integration.
- 🪶 **Zero dependencies** — built entirely with SwiftUI.

## Table of Contents

- [Requirements](#requirements)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Beyond Images](#beyond-images)
- [Configuration](#configuration)
- [Appearance Presets](#appearance-presets)
- [Programmatic Control](#programmatic-control)
- [Configuration Reference](#configuration-reference)
- [API Reference](#api-reference)
- [Use Cases](#use-cases)
- [Project Structure](#project-structure)
- [Running the Example](#running-the-example)
- [Testing](#testing)
- [Contributing](#contributing)
- [More SwiftUI Libraries](#more-swiftui-libraries)
- [License](#license)

## Requirements

| Platform | Minimum version |
|---|---|
| iOS | 17.0 |
| macOS | 14.0 |
| Swift | 5.9 |
| Xcode | 15.0 |

## Installation

### Xcode

1. Open your project in Xcode.
2. Select **File → Add Package Dependencies…**
3. Enter the repository URL:

```
https://github.com/wnifirami/SwiftUIComparisonSlider.git
```

4. Select **Up to Next Major Version** from `1.0.0`.
5. Add the **ComparisonSlider** library to your application target.

### Swift Package Manager

Add the following dependency to your `Package.swift`:

```swift
dependencies: [
    .package(
        url: "https://github.com/wnifirami/SwiftUIComparisonSlider.git",
        from: "1.0.0"
    )
]
```

Then add the library to your target dependencies:

```swift
.product(
    name: "ComparisonSlider",
    package: "SwiftUIComparisonSlider"
)
```

## Quick Start

Import the library and provide two SwiftUI views:

```swift
import SwiftUI
import ComparisonSlider

struct ContentView: View {
    @State private var splitFraction: CGFloat = 0.5

    var body: some View {
        ComparisonSliderView(
            splitFraction: $splitFraction
        ) {
            Image("before")
                .resizable()
                .scaledToFill()
        } rightView: {
            Image("after")
                .resizable()
                .scaledToFill()
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
```

Add your `before` and `after` images to your asset catalog, and you're ready to go.

## Beyond Images

SwiftUIComparisonSlider is not limited to images. Its generic API accepts any SwiftUI view, including gradients, text, shapes, and custom components.

```swift
import SwiftUI
import ComparisonSlider

struct GradientComparisonView: View {
    @State private var splitFraction: CGFloat = 0.5

    var body: some View {
        ComparisonSliderView(
            splitFraction: $splitFraction
        ) {
            LinearGradient(
                colors: [.orange, .pink],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        } rightView: {
            LinearGradient(
                colors: [.blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .frame(height: 300)
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }
}
```

## Configuration

Every visual property is controlled through `ComparisonSliderConfiguration`.

Start with `.default` and customize only the properties you need.

```swift
var config = ComparisonSliderConfiguration.default

config.colors.trackColor = .white
config.colors.handleIconColor = .white
config.colors.handleBackgroundColor = .black.opacity(0.4)

config.typography.leftLabelText = "Original"
config.typography.rightLabelText = "Generated"

config.spacing.trackWidth = 3
config.spacing.handleIconSize = 24

config.appearance.showsHandle = true
config.appearance.showsTrack = true
```

Pass the configuration to your slider:

```swift
ComparisonSliderView(
    splitFraction: $splitFraction,
    configuration: config
) {
    Image("before")
        .resizable()
        .scaledToFill()
} rightView: {
    Image("after")
        .resizable()
        .scaledToFill()
}
```

Configuration is a value type. Assigning a new configuration value updates the component live.

## Appearance Presets

The library provides `ComparisonSliderConfiguration.default` as its standard configuration.

Custom themes can be defined as configuration extensions, making them reusable throughout your application.

The example application includes three demonstration presets:

- **Ocean**
- **Sunset**
- **Minimal**

These presets are defined in `Example/ComparisonSliderConfiguration+Presets.swift` and are not part of the library's public API.

### Create Your Own Preset

```swift
extension ComparisonSliderConfiguration {
    static var brand: ComparisonSliderConfiguration {
        var config = ComparisonSliderConfiguration.default

        let brandColor = Color(
            red: 0.42,
            green: 0.13,
            blue: 0.63
        )

        config.colors.trackColor = brandColor
        config.colors.handleIconColor = brandColor

        config.typography.leftLabelText = "Before"
        config.typography.rightLabelText = "After"

        return config
    }
}
```

Apply your custom preset:

```swift
ComparisonSliderView(
    splitFraction: $splitFraction,
    configuration: .brand
) {
    Image("before")
        .resizable()
        .scaledToFill()
} rightView: {
    Image("after")
        .resizable()
        .scaledToFill()
}
```

## Programmatic Control

The slider position is exposed through a `Binding<CGFloat>`, allowing your application to read and update its position.

```swift
@State private var splitFraction: CGFloat = 0.5
```

| Value | Position |
|---|---|
| `0.0` | Left edge |
| `0.5` | Center |
| `1.0` | Right edge |

For example, reset the slider to its center position:

```swift
Button("Reset") {
    withAnimation(.spring()) {
        splitFraction = 0.5
    }
}
```

## Configuration Reference

### Colors — `config.colors`

| Property | Default | Description |
|---|---|---|
| `trackColor` | `.white.opacity(0.9)` | Vertical divider color |
| `handleIconColor` | `.white` | Chevron icon color |
| `handleBackgroundColor` | `.white.opacity(0.25)` | Handle capsule fill |
| `leftLabelTextColor` | `.white` | Left watermark text color |
| `rightLabelTextColor` | `.white` | Right watermark text color |
| `leftLabelBackgroundColor` | `.black.opacity(0.30)` | Left watermark capsule fill |
| `rightLabelBackgroundColor` | `.black.opacity(0.30)` | Right watermark capsule fill |
| `leftLabelShadowColor` | `.black.opacity(0.55)` | Left watermark shadow |
| `rightLabelShadowColor` | `.black.opacity(0.55)` | Right watermark shadow |

### Typography — `config.typography`

| Property | Default | Description |
|---|---|---|
| `leftLabelText` | `"Before"` | Left watermark text |
| `rightLabelText` | `"After"` | Right watermark text |
| `leftLabelFont` | `.caption.bold()` | Left watermark font |
| `rightLabelFont` | `.caption.bold()` | Right watermark font |

### Spacing — `config.spacing`

| Property | Default | Description |
|---|---|---|
| `trackWidth` | `2` | Divider thickness in points |
| `handleIconSize` | `22` | Chevron icon dimensions |
| `handleIconSpacing` | `4` | Gap between chevrons |
| `handleShadowRadius` | `6` | Handle shadow blur radius |
| `labelOuterPadding` | `8` | Distance from label to image edge |
| `labelInnerPaddingHorizontal` | `10` | Horizontal label padding |
| `labelInnerPaddingVertical` | `5` | Vertical label padding |
| `labelEdgeFadeThreshold` | `0.02` | Fraction at which labels stay fully visible |

### Appearance — `config.appearance`

| Property | Default | Description |
|---|---|---|
| `showsTrack` | `true` | Show the vertical divider |
| `showsHandle` | `true` | Show the drag handle |
| `showsLeftLabel` | `true` | Show the left watermark |
| `showsRightLabel` | `true` | Show the right watermark |

## API Reference

### ComparisonSliderView

| Parameter | Type | Default | Description |
|---|---|---|---|
| `splitFraction` | `Binding<CGFloat>` | Required | Current split position (0…1) |
| `configuration` | `ComparisonSliderConfiguration` | `.default` | Visual and behavioral configuration |
| `leftView` | `() -> LeftView` | Required | View displayed on the left |
| `rightView` | `() -> RightView` | Required | View displayed on the right |

## Use Cases

SwiftUIComparisonSlider can be used in a variety of applications:

- 📸 Photo editing and filter previews
- 🤖 AI-generated image comparisons
- 🖼️ Image enhancement and restoration
- 🏠 Interior design and renovation
- 🎨 UI and UX design comparisons
- 🌗 Light and dark appearance previews
- 🎬 Photography and color grading
- 📱 Custom SwiftUI comparison interfaces

## Project Structure

```
SwiftUIComparisonSlider/
├── Package.swift
├── ComparisonSlider.xcodeproj
├── Sources/ComparisonSlider/
│   ├── ComparisonSliderView.swift
│   ├── ComparisonSliderViewModel.swift
│   ├── Configuration/
│   │   ├── ComparisonSliderConfiguration.swift
│   │   ├── ComparisonSliderColors.swift
│   │   ├── ComparisonSliderTypography.swift
│   │   ├── ComparisonSliderSpacing.swift
│   │   └── ComparisonSliderAppearance.swift
│   ├── Views/
│   │   ├── ComparisonHandleView.swift
│   │   └── ComparisonWatermarkLabel.swift
│   └── Helpers/
│       └── ComparisonSliderMath.swift
├── Example/
│   ├── ExampleApp.swift
│   ├── ContentView.swift
│   ├── ConfigurationSheet.swift
│   ├── ConfigurationPreset.swift
│   └── ComparisonSliderConfiguration+Presets.swift
├── Tests/ComparisonSliderTests/
└── ComparisonSliderUITests/
```

## Running the Example

Clone the repository:

```bash
git clone https://github.com/wnifirami/SwiftUIComparisonSlider.git
cd SwiftUIComparisonSlider
```

Open the example project:

```bash
open ComparisonSlider.xcodeproj
```

Select the **ComparisonSlider** scheme and run the application on an iOS simulator using Xcode 15 or later.

The example application demonstrates interactive comparisons, appearance customization, and reusable configuration presets.

The example app compiles `Sources/ComparisonSlider` directly using the `ComparisonSlider` module name.

## Testing

Build the Swift package:

```bash
swift build
```

Run the package unit tests:

```bash
swift test
```

UI tests are available through the Xcode project.

## Contributing

Contributions, suggestions, and improvements are welcome!

- Report bugs through [GitHub Issues](https://github.com/wnifirami/SwiftUIComparisonSlider/issues).
- Suggest new features or customization options.
- Submit pull requests with improvements.
- Share feedback about the API and developer experience.

## More SwiftUI Libraries

### SwiftUIPhotoViewer

A customizable, Apple Photos-inspired photo viewer for SwiftUI applications.

[![SwiftUIPhotoViewer](https://img.shields.io/badge/GitHub-SwiftUIPhotoViewer-181717?logo=github)](https://github.com/wnifirami/SwiftUIPhotoViewer)

## License

SwiftUIComparisonSlider is available under the MIT license. See the [LICENSE](LICENSE) file for more information.

Copyright © 2026 Rami Ounifi.

---

<p align="center">
  If you find this library useful, consider giving it a ⭐
</p>

<p align="center">
  Made with ❤️ and SwiftUI
</p>
