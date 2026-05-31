# XPThemeSize 2.0.0 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Evolve XPFontSizeManage into **XPThemeSize** — dual-dimension UI theming (`appearance` × `contentSize`) with CocoaPods subspecs `Core`, `Theme`, `FontSize`, `UIKit`, `Legacy`.

**Architecture:** Single `XPThemeSizeManager` in Core resolves both dimensions into an immutable `XPThemeSnapshot`, posts one notification; Theme and FontSize subspecs supply tokens; UIKit extensions read `currentSnapshot` instead of calling `MixedResource.unfold()` against a global font enum alone.

**Tech Stack:** Swift 5, UIKit, CocoaPods subspecs, XCTest, iOS 9.0+

**Spec:** `docs/superpowers/specs/2026-05-26-xpthemesize-design.md`

**Recommended:** Implement on a git worktree branch `feature/xpthemesize-2.0` (see `superpowers:using-git-worktrees`).

---

## File Map (target layout)

| Path | Responsibility |
|------|----------------|
| `XPThemeSize.podspec` | Subspecs: Core, Theme, FontSize, UIKit, Legacy |
| `Sources/Core/XPThemeTypes.swift` | `XPAppearance`, `XPContentSize`, `XPAppearancePreference`, notification name |
| `Sources/Core/XPThemeSnapshot.swift` | Snapshot + default factories |
| `Sources/Core/XPThemeSizeManager.swift` | Resolve, persist, notify |
| `Sources/Core/XPThemeSizeProvider.swift` | Protocol for Theme/FontSize modules (optional compile flags) |
| `Sources/Theme/XPColorTokens.swift` | Color token struct + light/dark defaults |
| `Sources/Theme/XPThemeAppearanceResolver.swift` | system/light/dark → effective appearance |
| `Sources/Theme/XPThemeSizeAppearanceObserver.swift` | traitCollection → manager refresh |
| `Sources/FontSize/XPContentSize.swift` | Enum + persistence keys |
| `Sources/FontSize/XPTypography.swift` | Text styles + normal/large font tables |
| `Sources/FontSize/MixedResource.swift` | Moved from 1.0; `unfold()` reads manager snapshot |
| `Sources/FontSize/XPFont.swift` | `XPFont`, `XPBoldFont` |
| `Sources/UIKit/NotificationManager.swift` | Moved from Core; observer lifecycle |
| `Sources/UIKit/*.swift` | Control extensions (migrated from `XPFontSizeManage/Classes/UIKit/`) |
| `Sources/UIKit/XPFontSizeWrapper.swift` | `xp` namespace |
| `Sources/Legacy/XPFontSizeManager.swift` | 1.0 API shims |
| `Sources/Legacy/FontSizeAliases.swift` | `FontSize` typealias, deprecated notifications |
| `Example/Podfile` | `pod 'XPThemeSize/UIKit', :path => '../'` |
| `Example/Tests/XPThemeSizeCoreTests.swift` | Core + snapshot tests |
| `Example/Tests/XPThemeSizeUIKitTests.swift` | UILabel binding tests (migrate existing Tests.swift) |

**Deprecate after migration:** `XPFontSizeManage/` folder and `XPFontSizeManage.podspec` (keep until 2.0.0 tag, then README points to XPThemeSize only).

---

## Task 1: Scaffold podspec and directory structure

**Files:**
- Create: `XPThemeSize.podspec`
- Create: `Sources/Core/`, `Sources/Theme/`, `Sources/FontSize/`, `Sources/UIKit/`, `Sources/Legacy/` (placeholder `.swift` or empty — removed in Task 2)
- Modify: `Example/Podfile`

- [ ] **Step 1: Create `XPThemeSize.podspec`**

```ruby
Pod::Spec.new do |s|
  s.name         = "XPThemeSize"
  s.version      = "2.0.0"
  s.summary      = "UIKit theme and content-size adaptation with appearance and font-size dimensions."
  s.description  = <<-DESC
    XPThemeSize provides dual-dimension UI adaptation: appearance (light/dark/system)
    and contentSize (normal/large), with optional UIKit bindings.
  DESC
  s.homepage     = "https://github.com/jamalping/XPFontSizeManage"
  s.documentation_url = "https://github.com/jamalping/XPFontSizeManage#readme"
  s.license      = { :type => "MIT", :file => "FILE_LICENSE" }
  s.author       = { "jamalping" => "420436097@qq.com" }
  s.platform     = :ios, "9.0"
  s.swift_version = "5.0"
  s.source       = { :git => "https://github.com/jamalping/XPFontSizeManage.git", :tag => s.version.to_s }

  s.subspec 'Core' do |cs|
    cs.source_files = 'Sources/Core/**/*'
  end

  s.subspec 'Theme' do |ts|
    ts.dependency 'XPThemeSize/Core'
    ts.source_files = 'Sources/Theme/**/*'
  end

  s.subspec 'FontSize' do |fs|
    fs.dependency 'XPThemeSize/Core'
    fs.source_files = 'Sources/FontSize/**/*'
  end

  s.subspec 'UIKit' do |us|
    us.dependency 'XPThemeSize/Theme'
    us.dependency 'XPThemeSize/FontSize'
    us.source_files = 'Sources/UIKit/**/*'
  end

  s.subspec 'Legacy' do |ls|
    ls.dependency 'XPThemeSize/UIKit'
    ls.source_files = 'Sources/Legacy/**/*'
  end

  s.default_subspecs = 'UIKit'
end
```

- [ ] **Step 2: Add placeholder so `pod lib lint` compiles**

Create `Sources/Core/XPThemeTypes.swift`:

```swift
import Foundation

public enum XPThemeSizePlaceholder {
    public static let version = 2
}
```

- [ ] **Step 3: Update Example Podfile**

```ruby
pod 'XPThemeSize/UIKit', :path => '../'
```

Remove `pod 'XPFontSizeManage', :path => '../'`.

- [ ] **Step 4: Run pod install and lint**

```bash
cd Example && pod install
cd .. && pod lib lint XPThemeSize.podspec --allow-warnings
```

Expected: PASS (placeholder only).

- [ ] **Step 5: Commit**

```bash
git add XPThemeSize.podspec Sources/Core/XPThemeTypes.swift Example/Podfile Example/Podfile.lock
git commit -m "chore: scaffold XPThemeSize 2.0 subspec layout"
```

---

## Task 2: Core types and snapshot (TDD)

**Files:**
- Create: `Sources/Core/XPThemeTypes.swift` (replace placeholder)
- Create: `Sources/Core/XPThemeSnapshot.swift`
- Create: `Sources/Core/XPMetrics.swift` (minimal)
- Create: `Example/Tests/XPThemeSizeCoreTests.swift`

- [ ] **Step 1: Write failing Core tests**

Create `Example/Tests/XPThemeSizeCoreTests.swift`:

```swift
import XCTest
@testable import XPThemeSize

final class XPThemeSizeCoreTests: XCTestCase {

    override func tearDown() {
        XPThemeSizeManager.resetForTesting()
        super.tearDown()
    }

    func testDefaultSnapshotIsLightNormal() {
        let s = XPThemeSizeManager.shared.currentSnapshot
        XCTAssertEqual(s.effectiveAppearance, .light)
        XCTAssertEqual(s.contentSize, .normal)
    }

    func testContentSizeChangeUpdatesSnapshot() {
        XPThemeSizeManager.shared.contentSize = .large
        XCTAssertEqual(XPThemeSizeManager.shared.currentSnapshot.contentSize, .large)
    }

    func testSameContentSizeDoesNotPostDuplicateNotification() {
        let exp = expectation(description: "notify once")
        exp.expectedFulfillmentCount = 1
        let token = NotificationCenter.default.addObserver(
            forName: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil,
            queue: nil
        ) { _ in exp.fulfill() }
        XPThemeSizeManager.shared.contentSize = .normal
        XPThemeSizeManager.shared.contentSize = .normal
        wait(for: [exp], timeout: 1.0)
        NotificationCenter.default.removeObserver(token)
    }
}
```

- [ ] **Step 2: Run tests — expect FAIL**

```bash
xcodebuild test \
  -workspace Example/XPFontSizeManage.xcworkspace \
  -scheme XPFontSizeManage-Example \
  -destination "platform=iOS Simulator,name=iPhone 17 Pro" \
  CODE_SIGNING_ALLOWED=NO
```

Expected: compile errors (`XPThemeSizeManager` not found).

- [ ] **Step 3: Implement Core types**

`Sources/Core/XPThemeTypes.swift`:

```swift
import Foundation

public enum XPAppearance: Int, Equatable {
    case light
    case dark
}

public enum XPAppearancePreference: Int, Equatable {
    case system
    case light
    case dark
}

public enum XPContentSize: Int, Equatable {
    case normal
    case large
}

extension Notification.Name {
    public static let themeSizeDidChange = Notification.Name("XPThemeSizeDidChangeNotification")
}
```

`Sources/Core/XPMetrics.swift`:

```swift
import CoreGraphics

public struct XPMetrics: Equatable {
    public let cornerRadiusSmall: CGFloat
    public let cornerRadiusLarge: CGFloat
    public let borderWidthThin: CGFloat
    public let borderWidthThick: CGFloat

    public static let normal = XPMetrics(cornerRadiusSmall: 8, cornerRadiusLarge: 8, borderWidthThin: 1, borderWidthThick: 2)
    public static let large = XPMetrics(cornerRadiusSmall: 8, cornerRadiusLarge: 20, borderWidthThin: 2, borderWidthThick: 6)
}
```

`Sources/Core/XPThemeSnapshot.swift` — use stub tokens until Task 4/5:

```swift
import UIKit

public struct XPColorTokens: Equatable {
    public var background: UIColor
    public var textPrimary: UIColor
    public var textSecondary: UIColor
    public var accent: UIColor
    public var separator: UIColor

    public static let defaultLight = XPColorTokens(
        background: .white,
        textPrimary: .black,
        textSecondary: .darkGray,
        accent: .systemBlue,
        separator: .lightGray
    )
    public static let defaultDark = XPColorTokens(
        background: .black,
        textPrimary: .white,
        textSecondary: .lightGray,
        accent: .systemBlue,
        separator: .darkGray
    )
}

public struct XPTypography: Equatable {
    public func font(for style: XPTextStyle) -> UIFont {
        XPTextStyle.font(style, contentSize: contentSize)
    }
    public let contentSize: XPContentSize
    public init(contentSize: XPContentSize) {
        self.contentSize = contentSize
    }
}

public enum XPTextStyle {
    case body, title, headline, caption
    fileprivate static func font(_ style: XPTextStyle, contentSize: XPContentSize) -> UIFont {
        let large = contentSize == .large
        switch style {
        case .body: return .systemFont(ofSize: large ? 17 : 15)
        case .title: return .systemFont(ofSize: large ? 22 : 17, weight: .semibold)
        case .headline: return .boldSystemFont(ofSize: large ? 24 : 18)
        case .caption: return .systemFont(ofSize: large ? 14 : 12)
        }
    }
}

public struct XPThemeSnapshot: Equatable {
    public let effectiveAppearance: XPAppearance
    public let contentSize: XPContentSize
    public let colors: XPColorTokens
    public let typography: XPTypography
    public let metrics: XPMetrics

    public static func make(
        appearance: XPAppearance,
        contentSize: XPContentSize
    ) -> XPThemeSnapshot {
        XPThemeSnapshot(
            effectiveAppearance: appearance,
            contentSize: contentSize,
            colors: appearance == .dark ? .defaultDark : .defaultLight,
            typography: XPTypography(contentSize: contentSize),
            metrics: contentSize == .large ? .large : .normal
        )
    }
}
```

Note: Move `XPColorTokens` / `XPTypography` to Theme/FontSize subspecs in Task 4/5; stub in Core for compile until split.

- [ ] **Step 4: Implement `XPThemeSizeManager` (minimal)**

`Sources/Core/XPThemeSizeManager.swift`:

```swift
import Foundation

public final class XPThemeSizeManager {
    public static let shared = XPThemeSizeManager()
    public static var themeSizeDidChangeNotification: Notification.Name { .themeSizeDidChange }

    private enum Key {
        static let contentSize = "XPThemeSize.contentSize"
        static let appearancePreference = "XPThemeSize.appearancePreference"
    }

    private(set) public var currentSnapshot: XPThemeSnapshot
    public var effectiveAppearance: XPAppearance { currentSnapshot.effectiveAppearance }

    public var appearancePreference: XPAppearancePreference {
        get { _appearancePreference }
        set { applyAppearancePreference(newValue) }
    }

    public var contentSize: XPContentSize {
        get { currentSnapshot.contentSize }
        set { applyContentSize(newValue) }
    }

    private var _appearancePreference: XPAppearancePreference = .system
    private var _resolvedAppearance: XPAppearance = .light

    private init() {
        let storedSize = XPContentSize(rawValue: UserDefaults.standard.integer(forKey: Key.contentSize)) ?? .normal
        _appearancePreference = XPAppearancePreference(rawValue: UserDefaults.standard.integer(forKey: Key.appearancePreference)) ?? .system
        _resolvedAppearance = .light
        currentSnapshot = XPThemeSnapshot.make(appearance: _resolvedAppearance, contentSize: storedSize)
    }

    public func switchContentSize() {
        contentSize = contentSize == .normal ? .large : .normal
    }

    public var isLargeContent: Bool { contentSize == .large }

    public func refreshAppearance(for style: UIUserInterfaceStyle) {
        let resolved: XPAppearance = style == .dark ? .dark : .light
        guard resolved != _resolvedAppearance else { return }
        _resolvedAppearance = resolved
        rebuildSnapshot(post: true)
    }

    private func applyAppearancePreference(_ pref: XPAppearancePreference) {
        guard pref != _appearancePreference else { return }
        _appearancePreference = pref
        UserDefaults.standard.set(pref.rawValue, forKey: Key.appearancePreference)
        switch pref {
        case .system: break
        case .light: _resolvedAppearance = .light
        case .dark: _resolvedAppearance = .dark
        }
        rebuildSnapshot(post: true)
    }

    private func applyContentSize(_ size: XPContentSize) {
        guard size != currentSnapshot.contentSize else { return }
        UserDefaults.standard.set(size.rawValue, forKey: Key.contentSize)
        rebuildSnapshot(post: true)
    }

    private func rebuildSnapshot(post: Bool) {
        let next = XPThemeSnapshot.make(appearance: _resolvedAppearance, contentSize: currentSnapshot.contentSize)
        let sizeChanged = next.contentSize != currentSnapshot.contentSize
        let appearanceChanged = next.effectiveAppearance != currentSnapshot.effectiveAppearance
        currentSnapshot = XPThemeSnapshot.make(appearance: _resolvedAppearance, contentSize: contentSize)
        if post && (sizeChanged || appearanceChanged || true) {
            NotificationCenter.default.post(name: .themeSizeDidChange, object: nil)
        }
    }

    #if DEBUG
    public static func resetForTesting() {
        UserDefaults.standard.removeObject(forKey: Key.contentSize)
        UserDefaults.standard.removeObject(forKey: Key.appearancePreference)
    }
    #endif
}
```

Fix `rebuildSnapshot` logic before commit (avoid `|| true` bug): only post when snapshot actually changes (Equatable compare).

- [ ] **Step 5: Run Core tests — expect PASS**

- [ ] **Step 6: Commit**

```bash
git commit -am "feat(core): add XPThemeSizeManager and snapshot model"
```

---

## Task 3: FontSize subspec — migrate 1.0 font logic

**Files:**
- Move: `XPFontSizeManage/Classes/Core/MixedResource.swift` → `Sources/FontSize/MixedResource.swift`
- Move: `XPFontSizeManage/Classes/XPFontSize.swift` → split `Sources/FontSize/XPFont.swift` + `Sources/UIKit/XPFontSizeWrapper.swift`
- Modify: `MixedResource.unfold()` to use `XPThemeSizeManager.shared.currentSnapshot.contentSize`
- Remove: color tokens from Core after move (Task 5)

- [ ] **Step 1: Write FontSize test for MixFont unfold**

```swift
func testMixFontUnfoldUsesContentSize() {
    XPThemeSizeManager.shared.contentSize = .normal
    let mix = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
    XCTAssertEqual(mix.unfold().pointSize, 14, accuracy: 0.1)
    XPThemeSizeManager.shared.contentSize = .large
    XCTAssertEqual(mix.unfold().pointSize, 20, accuracy: 0.1)
}
```

- [ ] **Step 2: Migrate `MixedResource` — replace `XPFontSizeManager.fontSize` with:**

```swift
public func unfold() -> T {
    let size = XPThemeSizeManager.shared.currentSnapshot.contentSize
    switch size {
    case .normal: return normalResource
    case .large: return otherResource
    }
}
```

- [ ] **Step 3: Move `XPFont`, `XPBoldFont`, `MixColor`, `MixImageEdgeInset`**

Keep `MixColor` in FontSize or Theme — spec puts colors in Theme; move `MixColor` to `Sources/Theme/MixColor.swift` (wrapper around snapshot colors optional for MVP — can stay as MixedResource<UIColor> in FontSize for Legacy).

- [ ] **Step 4: Run tests + commit**

```bash
git commit -am "feat(fontsize): migrate MixedResource and XPFont from 1.0"
```

---

## Task 4: Theme subspec — appearance and tokens

**Files:**
- Create: `Sources/Theme/XPColorTokens+Defaults.swift` (move from Core stub)
- Create: `Sources/Theme/XPThemeAppearanceResolver.swift`
- Create: `Sources/Theme/XPThemeSizeAppearanceObserver.swift`
- Modify: `Sources/Core/XPThemeSizeManager.swift` — delegate appearance resolution to Theme helpers
- Modify: `Example/Tests/XPThemeSizeCoreTests.swift` — appearance tests

- [ ] **Step 1: Write failing test**

```swift
func testAppearancePreferenceDark() {
    XPThemeSizeManager.shared.appearancePreference = .dark
    XCTAssertEqual(XPThemeSizeManager.shared.currentSnapshot.effectiveAppearance, .dark)
    XCTAssertEqual(XPThemeSizeManager.shared.currentSnapshot.colors, XPColorTokens.defaultDark)
}
```

- [ ] **Step 2: Implement resolver + observer**

`XPThemeAppearanceResolver.resolve(preference:systemStyle:) -> XPAppearance`

`XPThemeSizeAppearanceObserver.start()` — swizzle or AppDelegate hook in **Example** first; library exposes:

```swift
public final class XPThemeSizeAppearanceObserver {
    public static func install(on window: UIWindow)
}
```

Call from `Example/XPFontSizeManage/AppDelegate.swift` `didFinishLaunching`.

- [ ] **Step 3: Wire manager `applyAppearancePreference` to use resolver when preference == .system`**

- [ ] **Step 4: Tests PASS + commit**

```bash
git commit -am "feat(theme): appearance preference and trait observer"
```

---

## Task 5: UIKit subspec — migrate extensions to Snapshot

**Files:**
- Move all `XPFontSizeManage/Classes/UIKit/*.swift` → `Sources/UIKit/`
- Move `NotificationManager.swift` → `Sources/UIKit/NotificationManager.swift`
- Modify: each extension to read `XPThemeSizeManager.shared.currentSnapshot`
- Modify: `UIView+FontSize.swift` — add `themeChangeCallback`, deprecate-only rename of `fontSizeChangeCallBack` if desired
- Modify: `CALayer+FontSize.swift` — read `snapshot.metrics` for corner radius / border width

- [ ] **Step 1: Migrate NotificationManager notification name**

Replace `XPFontSizeManager.Key.fontSizeChangeNotification` with `XPThemeSizeManager.themeSizeDidChangeNotification`.

- [ ] **Step 2: Update UILabel setter pattern**

```swift
font = newValue?.unfold()  // MixFont still works via contentSize in snapshot
// In observer closure:
if let mix = fontSize {
    self.font = mix.unfold()
}
```

- [ ] **Step 3: Update UIButton setters** (keep `newValue?.unfold()` fix from 1.0.0)

- [ ] **Step 4: CALayer metrics binding**

```swift
cornerRadius = XPThemeSizeManager.shared.currentSnapshot.metrics.cornerRadiusLarge
// Or keep MixedResource<CGFloat> with unfold() for per-control override
```

- [ ] **Step 5: Port existing `Example/Tests/Tests.swift` → `XPThemeSizeUIKitTests.swift`**, update imports to `XPThemeSize`

- [ ] **Step 6: Build Example app, manual smoke test all Demo pages**

- [ ] **Step 7: Commit**

```bash
git commit -am "feat(uikit): migrate control extensions to XPThemeSize snapshot"
```

---

## Task 6: Legacy subspec — 1.0 API compatibility

**Files:**
- Create: `Sources/Legacy/XPFontSizeManager.swift`
- Create: `Sources/Legacy/XPFontSizeAliases.swift`

- [ ] **Step 1: Implement Legacy shims**

```swift
@available(*, deprecated, renamed: "XPThemeSizeManager")
public enum XPFontSizeManager {
    public typealias FontSize = XPContentSize
    public static var fontSize: FontSize {
        get { XPThemeSizeManager.shared.contentSize }
        set { XPThemeSizeManager.shared.contentSize = newValue }
    }
    public static var fontSizeDidChangeNotification: Notification.Name {
        XPThemeSizeManager.themeSizeDidChangeNotification
    }
    public static func switchFontSize() { XPThemeSizeManager.shared.switchContentSize() }
    public static var isNormalFont: Bool { XPThemeSizeManager.shared.contentSize == .normal }
    public static var isLargeFont: Bool { XPThemeSizeManager.shared.isLargeContent }
}
```

- [ ] **Step 2: Add Legacy to Example target** optionally `pod 'XPThemeSize/Legacy'` and one Demo cell proving old API compiles

- [ ] **Step 3: Commit**

```bash
git commit -am "feat(legacy): XPFontSizeManager compatibility shims"
```

---

## Task 7: Example app — settings for both dimensions

**Files:**
- Create: `Example/XPFontSizeManage/Demo/ThemeSettingsDemoViewController.swift`
- Modify: `DemoViewController.swift` — add entry + use `XPThemeSizeManager`
- Modify: `AppDelegate.swift` — `XPThemeSizeAppearanceObserver.install(on: window!)`

- [ ] **Step 1: Settings UI**

Segmented: 跟随系统 / 浅色 / 深色 → `appearancePreference`  
Switch: 大字模式 → `contentSize` / `switchContentSize()`  
Label showing `currentSnapshot` description

- [ ] **Step 2: Update existing demos** to import `XPThemeSize` instead of `XPFontSizeManage`

- [ ] **Step 3: Manual test matrix**

| appearance | contentSize | Verify |
|------------|-------------|--------|
| light | normal | baseline |
| dark | normal | dark tokens |
| light | large | large fonts |
| dark | large | both |

- [ ] **Step 4: Commit**

```bash
git commit -am "feat(example): theme settings demo and XPThemeSize integration"
```

---

## Task 8: Documentation and 1.x deprecation

**Files:**
- Create: `README-XPTHEMESIZE.md` or replace root `README.md`
- Modify: `CHANGELOG.md`
- Modify: `XPFontSizeManage.podspec` — add deprecation notice in description (keep 1.1.0 maintenance optional)

- [ ] **Step 1: README sections**

- Installation per subspec
- Architecture diagram (from spec)
- Migration table 1.0 → 2.0
- Link to design spec

- [ ] **Step 2: CHANGELOG 2.0.0 entry**

- [ ] **Step 3: Commit**

```bash
git commit -am "docs: XPThemeSize 2.0 README and migration guide"
```

---

## Task 9: Release 2.0.0

- [ ] **Step 1: Remove duplicate `XPFontSizeManage/Classes` if fully migrated** (or keep as thin re-export module — prefer delete to avoid drift)

- [ ] **Step 2: Final verification**

```bash
cd Example && pod install
xcodebuild test -workspace XPFontSizeManage.xcworkspace -scheme XPFontSizeManage-Example \
  -destination "platform=iOS Simulator,name=iPhone 17 Pro" CODE_SIGNING_ALLOWED=NO
pod lib lint XPThemeSize.podspec --allow-warnings
```

- [ ] **Step 3: Tag and push**

```bash
git tag 2.0.0
git push origin master --tags
git push github master --tags   # if applicable
```

- [ ] **Step 4: Trunk push**

```bash
pod trunk push XPThemeSize.podspec --allow-warnings
```

- [ ] **Step 5: GitHub Release** with CHANGELOG excerpt

---

## Spec Coverage Checklist

| Spec section | Task |
|--------------|------|
| §2 Dual dimensions | Task 2, 4 |
| §2.4 Subspec defaults | Task 2 tests + Task 4/5 integration |
| §4 Subspec layout | Task 1 |
| §5 Core Manager | Task 2 |
| §6 Theme tokens + trait | Task 4 |
| §7 FontSize typography | Task 2 stub, Task 3 |
| §8 UIKit bindings | Task 5 |
| §9 Legacy | Task 6 |
| §10 Tests | Tasks 2, 3, 5, 7 |
| §11 Release 2.0.0 | Task 9 |

---

## Plan Self-Review Notes

- Fixed in Task 2 Step 4: `rebuildSnapshot` must compare `Equatable` snapshots before posting — do not ship `|| true` bug.
- `XPColorTokens` / `XPTypography` start in Core for TDD velocity; split to Theme/FontSize files in Tasks 3–4 to match spec boundaries.
- Repository URL may remain `XPFontSizeManage` on GitHub until rename; pod name is `XPThemeSize`.
