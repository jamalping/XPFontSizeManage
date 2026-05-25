# Changelog

本文件记录各版本的重要变更。版本号遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。

## [Unreleased]

## [0.1.0] - 2026-05-22

### Changed

- **Breaking**：所有 `AA` / `aa` 前缀 API 重命名为 `XP` / `xp`（如 `AAFont` → `XPFont`，`aaControlNormalFont` → `xpControlNormalFont`）
- 文档与发布配置以 Gitee 为主仓库；`podspec` `source` 指向 Gitee
- 使用 GitHub Actions 替代 Travis CI

### Fixed

- 修复 `UIButton` 的 `xpControl*Font` / `xpControl*TitleColor` setter 使用旧值的问题，改为使用 `newValue`
- `NotificationManager` 销毁时仅移除本库字号通知，避免误删其他 `NotificationCenter` 监听
- `XPFontSizeManager` 重复设置相同 `fontSize` 时不再重复发通知
- `CALayer` 方法名 `updateCornerRadiu` 更正为 `updateCornerRadius`
- 移除库内调试输出（`print` / `debugPrint`）

### Added

- 公开 `XPFontSizeManager.fontSizeDidChangeNotification` 供业务层监听
- 核心逻辑单元测试（`XPFontSizeManager`、`MixFont`、`UILabel` 联动）

### Removed

- 无实现的遗留源文件 `FontType.swift`、`NSObject+FontType.swift`

## [0.0.10] - 2022-09

### Added

- `XPFontSizeManager` 全局普通/大号模式与 `UserDefaults` 持久化
- `MixedResource` / `MixFont` / `MixColor` 等双态资源
- `UILabel`、`UITextField`、`UITextView`、`UIButton`、`UIView`、`CALayer` 扩展
- Example 演示工程

[Unreleased]: https://gitee.com/jamalping/XPFontSizeManage/compare/0.1.0...master
[0.1.0]: https://gitee.com/jamalping/XPFontSizeManage/releases/tag/0.1.0
[0.0.10]: https://gitee.com/jamalping/XPFontSizeManage/releases/tag/0.0.10
