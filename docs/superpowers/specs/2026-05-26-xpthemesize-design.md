# XPThemeSize 设计规格（2.0.0）

**日期：** 2026-05-26  
**状态：** 已批准（brainstorming）  
**前身：** XPFontSizeManage 1.0.0  
**主 Pod 名：** `XPThemeSize`

---

## 1. 背景与目标

### 1.1 问题

XPFontSizeManage 1.0 提供「普通 / 大号」双档 UI 适配（字体、颜色、边距、圆角），但存在：

- 库名与能力不匹配（`FontSizeManage` 实际管理多种 UI 资源）；
- 仅有 `normal` / `large` 一档字号维度，无浅色/深色主题维度；
- `MixResource` 分散在业务中，难以扩展为完整主题。

### 1.2 目标（已确认）

| 维度 | 说明 |
|------|------|
| **A. 关怀模式 / 大字版** | 强化 `contentSize`：normal / large，App 内开关为主 |
| **B. 浅色 / 深色** | `appearance`：light / dark，默认跟随系统，可覆盖 |

### 1.3 非目标（MVP 不做）

- SwiftUI Subspec
- 远程 JSON 主题
- contentSize 跟随系统 Dynamic Type（仅留扩展点）
- 高对比度等第三维度
- 完整 Design System（图标、动画等）

---

## 2. 核心模型

### 2.1 双独立维度

```text
appearance（外观）     ×     contentSize（内容尺寸）
.light | .dark              .normal | .large
         ↓
   XPThemeSnapshot（当前生效主题快照）
```

- **组合方式：** 两个独立维度（非四套固定主题 ID）。
- **解析：** Core 中 `XPThemeSizeManager` 统一解析并生成 Snapshot。

### 2.2 appearance（Theme Subspec）

**用户偏好（持久化）：**

```swift
enum XPAppearancePreference {
    case system   // 默认：跟随系统
    case light    // 始终浅色
    case dark     // 始终深色
}
```

**有效值：** `XPAppearance` = `.light` | `.dark`（解析 `system` 后的结果）。

**系统跟随：** 安装 Theme 后监听 `traitCollectionDidChange`；仅 FontSize 时不监听，`effectiveAppearance` 固定 `.light`。

### 2.3 contentSize（FontSize Subspec）

**MVP：** App 内 `normal` / `large`，`UserDefaults` 持久化，与 1.0 行为一致。

**后续：** 可选 `contentSizePreference: .app | .system` 映射 `UIContentSizeCategory`。

### 2.4 单独安装 Subspec 时的默认

| 已安装 | 缺失维度的默认 |
|--------|----------------|
| 仅 `FontSize` | appearance 固定 **light**（不跟系统） |
| 仅 `Theme` | contentSize 固定 **normal** |
| `Theme` + `FontSize` | 用户配置 + 系统跟随生效 |

---

## 3. 架构方案（选定）

**方案 1：Core 统一解析（推荐并已采纳）**

- 单一 `XPThemeSizeManager` + 单一通知 `themeSizeDidChangeNotification`。
- Theme / FontSize 作为维度数据提供者，由 Core 组装 `XPThemeSnapshot`。
- 避免双 Manager 双通知（方案 2）及插件过度设计（方案 3，留作日后扩展）。

```text
┌─────────────────────────────────────────┐
│  XPThemeSizeManager (Core)              │
│  appearancePreference + contentSize     │
│  → resolve → XPThemeSnapshot            │
│  → notify once                          │
└───────────────┬─────────────────────────┘
                │
    ┌───────────┴───────────┐
    ▼                       ▼
 Theme Subspec         FontSize Subspec
 ColorTokens           Typography, MixFont
 trait 监听             contentSize API
    └───────────┬───────────┘
                ▼
          UIKit Subspec
     关联对象 + 读 Snapshot 写回 UI
                │
          Legacy Subspec (可选)
     XPFontSizeManager 等 1.x API
```

---

## 4. 模块与 Subspec

### 4.1 目录结构

```text
XPThemeSize/
├── XPThemeSize.podspec
├── Sources/
│   ├── Core/
│   ├── Theme/
│   ├── FontSize/
│   ├── UIKit/
│   └── Legacy/
├── Example/
└── docs/
```

### 4.2 Pod 依赖

```ruby
# Core — 无 UIKit 以外依赖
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
```

### 4.3 推荐集成方式

```ruby
pod 'XPThemeSize/UIKit'      # 新项目默认
pod 'XPThemeSize/Legacy'     # 1.x API 过渡
pod 'XPThemeSize/Theme'      # 仅深浅色
pod 'XPThemeSize/FontSize'   # 仅大字版
```

---

## 5. Core 规格

### 5.1 XPThemeSnapshot

```swift
struct XPThemeSnapshot: Equatable {
    let effectiveAppearance: XPAppearance      // .light | .dark
    let contentSize: XPContentSize             // .normal | .large
    let colors: XPColorTokens
    let typography: XPTypography
    let metrics: XPMetrics                     // MVP: 圆角、间距默认值
}
```

### 5.2 XPThemeSizeManager

**职责：**

1. 读写 `appearancePreference`、`contentSize`
2. 解析有效 appearance（含系统跟随）
3. 组装 `currentSnapshot`
4. 变更时发 `themeSizeDidChangeNotification`（相同 Snapshot 不重复通知）
5. `UserDefaults` 持久化

**公开访问：**

```swift
var currentSnapshot: XPThemeSnapshot { get }
var appearancePreference: XPAppearancePreference { get set }  // Theme
var contentSize: XPContentSize { get set }                   // FontSize
```

---

## 6. Theme Subspec 规格

### 6.1 XPColorTokens（MVP）

| Token | 用途 |
|-------|------|
| `background` | 页面背景 |
| `textPrimary` | 主文字 |
| `textSecondary` | 次要文字 |
| `accent` | 强调色 |
| `separator` | 分割线 |

内置 `defaultLightTokens`、`defaultDarkTokens`。自定义色板注册为 2.1+ 可选。

### 6.2 系统 trait 监听

- 在 App 层或库提供的 `XPThemeSizeAppearanceObserver` 中监听窗口 / scene 的 `traitCollection`。
- `appearancePreference == .system` 时更新 Snapshot。

---

## 7. FontSize Subspec 规格

### 7.1 XPContentSize

```swift
enum XPContentSize: Int {
    case normal
    case large
}
```

### 7.2 XPTypography

```swift
enum XPTextStyle {
    case body, title, headline, caption
}

struct XPTypography {
    func font(for style: XPTextStyle) -> UIFont
}
```

- normal / large 各一套字号表。

### 7.3 MixFont / XPFont

- 保留 1.0 声明式双档字体；内部实现改为基于当前 `contentSize` 与 Snapshot，而非直接读 `XPFontSizeManager.fontSize`。
- `MixedResource<T>.unfold()` 在 FontSize 内实现或迁到 Core 的 Snapshot 解析。

---

## 8. UIKit Subspec 规格

### 8.1 绑定流程

1. 设置绑定（`fontSize`、`xpControl*Font`、`themeColor` 等）
2. 立即按 `currentSnapshot` 应用
3. 注册 `themeSizeDidChangeNotification`
4. 回调中重新读 `currentSnapshot` 写回 UI

### 8.2 控件（MVP 与 1.0 对齐）

| 控件 | API |
|------|-----|
| UILabel / TextField / TextView | `fontSize`, `xp.fontSize`；可选 `textStyle` |
| UIButton | `xpControl*Font`；颜色 MVP 保留 `MixColor`，deprecated 引导 Token |
| UIView | `themeChangeCallback((XPThemeSnapshot) -> Void)` |
| CALayer | `xpCornerRadius` / `xpBorderWidth` 读 `snapshot.metrics` |

### 8.3 NotificationManager

- 内部类；`deinit` 仅移除本库通知名。
- Selector 与闭包监听去重逻辑保留。

---

## 9. Legacy Subspec（1.0 兼容）

| 1.0 | 2.0 |
|-----|-----|
| `XPFontSizeManager` | 转发 `XPThemeSizeManager.contentSize` 等 |
| `FontSize` | `typealias XPContentSize` |
| `fontSizeDidChangeNotification` | 别名 `themeSizeDidChangeNotification` |
| `MixFont`, `MixColor`, `MixImageEdgeInset` | 保留，`@available(*, deprecated)` |
| `xpControl*`, `fontSize` | 保留，实现改读 Snapshot |

---

## 10. 测试策略

### 10.1 单元测试

- Snapshot 四种组合（light/dark × normal/large）
- 仅 Theme / 仅 FontSize 默认 Snapshot
- 相同偏好不重复通知
- UILabel 绑定后切换 appearance 与 contentSize

### 10.2 Example

- 设置页：外观（跟随系统 / 浅色 / 深色）+ 大字开关
- 演示单独 Subspec 与 UIKit 全套
- 列表 cell 随 Snapshot 变化（可选）

---

## 11. 发版策略

| 项 | 决策 |
|----|------|
| 版本号 | **2.0.0**（Breaking，Legacy 缓解） |
| Pod 名 | **XPThemeSize**（新 Trunk） |
| XPFontSizeManage 1.x | README 标明维护模式，引导迁移 |
| Git 仓库 | 建议重命名或保留仓名仅改 Pod（实施时确认） |
| 文档 | README 分 Subspec + 1.0→2.0 迁移表 |

---

## 12. 实施顺序

1. 目录 + podspec Subspec + 空模块编译
2. Core（Manager、Snapshot、通知、持久化）
3. FontSize（迁移 1.0 字号逻辑）
4. Theme（appearance、tokens、trait）
5. UIKit（改读 Snapshot）
6. Legacy + Example + 测试
7. 文档 + tag 2.0.0 + Trunk push

---

## 13. 决策记录

| 问题 | 决策 |
|------|------|
| 首要目标 | A 关怀大字 + B 浅深色 |
| 组合模型 | 双维度 appearance × contentSize |
| appearance 来源 | 默认跟随系统，可覆盖浅/深/跟随 |
| contentSize 来源 | MVP App 内开关；后续可选跟随系统 |
| 发布形态 | 同仓库多 Subspec，重命名 |
| 主 Pod 名 | XPThemeSize |
| Subspec 独立 | 可单独安装，缺省维度用默认 |
| 架构 | Core 统一解析 + 单次通知 |

---

*下一步：implementation plan（writing-plans skill）*
