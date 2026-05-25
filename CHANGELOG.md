# Changelog

本文件记录各版本的重要变更。版本号遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。

## [Unreleased]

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

[Unreleased]: https://github.com/jamalping/XPFontSizeManage/compare/1.0.0...HEAD
[1.0.0]: https://github.com/jamalping/XPFontSizeManage/releases/tag/1.0.0
[0.1.0]: https://github.com/jamalping/XPFontSizeManage/releases/tag/0.1.0
[0.0.10]: https://github.com/jamalping/XPFontSizeManage/releases/tag/0.0.10
