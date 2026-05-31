# Changelog

本文件记录各版本的重要变更。版本号遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。

## [Unreleased]

## [2.0.0] - 2026-06-01

### Added

- 新 Pod **XPThemeSize**：双维度主题（`appearance` × `contentSize`）
- Subspec：`Core`、`Theme`、`FontSize`、`UIKit`、`Legacy`
- `XPThemeSizeManager`、`XPThemeSnapshot`、`XPColorTokens`、`XPMetrics`
- `registerColorTokensProvider` / `registerTypographyProvider` 自定义全局色板与排版
- `XPColorTokens.extra`、`fromDesignTokens`、`color(named:)` 对接设计 token 表
- `XPTypographyScale` 可注入字号表
- `XPThemeAppearanceResolver`、`XPThemeSizeAppearanceObserver`（系统深浅色跟随）
- Example：主题与字号设置页、设计色板 Demo、Legacy API 演示
- 单元测试：`XPThemeSizeCoreTests`、`XPThemeSizeFontSizeTests`、`XPThemeSizeUIKitTests`、`XPThemeSizeLegacyTests`

### Changed

- **Breaking：** 主入口由 `XPFontSizeManage` 迁至 `XPThemeSize`；全局状态由 `XPFontSizeManager` 迁至 `XPThemeSizeManager`
- `MixedResource.unfold()` 依据 `currentSnapshot.contentSize` 解析（不再读 1.0 全局 `fontSize`）
- 字号变更通知更名为 `themeSizeDidChangeNotification`
- `UIView.fontSizeChangeCallBack` 更名为 `themeChangeCallback`（参数 `XPContentSize`），旧名 deprecated
- Example 默认集成 `XPThemeSize/UIKit` + `Legacy`，移除对 1.0 Pod 的依赖
- 移除仓库内重复目录 `XPFontSizeManage/Classes`（1.0 源码请使用 tag `1.0.0`）

### Deprecated

- Pod `XPFontSizeManage` 1.x：请迁移至 `XPThemeSize`；过渡期可使用 `XPThemeSize/Legacy`

## [1.0.0] - 2026-05-26

### Added

- 首个稳定版本发布；主仓库迁移至 GitHub
- Example Demo 完善：全局/子页模式状态、三种字体绑定方式对比、列表 cell 随模式放大

### Changed

- `podspec` `homepage` / `source` 指向 GitHub
- README 架构文档与 Example 说明更新

## [0.1.0] - 2026-05-22

### Changed

- **Breaking**：所有 `AA` / `aa` 前缀 API 重命名为 `XP` / `xp`
- 使用 GitHub Actions CI；发布配置支持 Gitee

### Fixed

- `UIButton` setter 使用 `newValue`；`NotificationManager` 精确移除监听
- `XPFontSizeManager` 相同档位不重复通知；`updateCornerRadius` 命名修正
- 移除库内调试输出

### Added

- `XPFontSizeManager.fontSizeDidChangeNotification`
- 核心单元测试

### Removed

- 遗留空文件 `FontType.swift`、`NSObject+FontType.swift`

## [0.0.10] - 2022-09

### Added

- 初始版本：`XPFontSizeManager`、`MixedResource`、UIKit 扩展与 Example

[Unreleased]: https://github.com/jamalping/XPFontSizeManage/compare/2.0.0...HEAD
[2.0.0]: https://github.com/jamalping/XPFontSizeManage/compare/1.0.0...2.0.0
[1.0.0]: https://github.com/jamalping/XPFontSizeManage/releases/tag/1.0.0
[0.1.0]: https://github.com/jamalping/XPFontSizeManage/releases/tag/0.1.0
[0.0.10]: https://github.com/jamalping/XPFontSizeManage/releases/tag/0.0.10
