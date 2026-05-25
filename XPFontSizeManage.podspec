Pod::Spec.new do |s|

  s.name         = "XPFontSizeManage"
  s.version      = "0.0.10"
  s.summary      = "UIKit library for normal/large font mode with automatic UI refresh."

  s.description  = <<-DESC
    XPFontSizeManage helps iOS apps switch between normal and large UI configurations
    (fonts, colors, corner radius, insets) with UserDefaults persistence and
    NotificationCenter-driven updates across UILabel, UIButton, UIView, CALayer, and more.
  DESC

  s.homepage     = "https://github.com/jamalping/XPFontSizeManage"
  s.documentation_url = "https://github.com/jamalping/XPFontSizeManage#readme"

  s.license      = { :type => "MIT", :file => "FILE_LICENSE" }

  s.author       = { "jamalping" => "420436097@qq.com" }

  s.platform     = :ios, "9.0"
  s.swift_version = "5.0"

  s.source       = { :git => "https://github.com/jamalping/XPFontSizeManage.git", :tag => s.version.to_s }

  s.source_files = "XPFontSizeManage/Classes/**/*"

end
