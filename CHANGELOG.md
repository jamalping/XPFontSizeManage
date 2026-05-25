# Changelog

本文件记录各版本的重要变更。版本号遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。

## [Unreleased]

### Changed

- **Breaking**：所有 `AA` / `aa` 前缀 API 重命名为 `XP` / `xp`（如 `AAFont` → `XPFont`，`aaControlNormalFont` → `xpControlNormalFont`）
- 文档与发布配置面向 GitHub / CocoaPods Trunk
- 使用 GitHub Actions 替代 Travis CI
- 移除无实现的遗留源文件 `FontType.swift`、`NSObject+FontType.swift`

## [0.0.10] - 2022-09

### Added

- `XPFontSizeManager` 全局普通/大号模式与 `UserDefaults` 持久化
- `MixedResource` / `MixFont` / `MixColor` 等双态资源
- `UILabel`、`UITextField`、`UITextView`、`UIButton`、`UIView`、`CALayer` 扩展
- Example 演示工程

[Unreleased]: https://github.com/jamalping/XPFontSizeManage/compare/0.0.10...HEAD
[0.0.10]: https://github.com/jamalping/XPFontSizeManage/releases/tag/0.0.10
