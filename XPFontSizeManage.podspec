Pod::Spec.new do |s|

  s.name         = "XPFontSizeManage"
  s.version      = "1.0.0"
  s.summary      = "[Deprecated] Use XPThemeSize 2.0 — UIKit normal/large font mode."

  s.description  = <<-DESC
    DEPRECATED: This pod is superseded by XPThemeSize 2.0 (appearance + contentSize).
    New projects should use `pod 'XPThemeSize/UIKit'`. For minimal migration, use
    `pod 'XPThemeSize/Legacy'` with the new pod. XPFontSizeManage 1.0 remains available
    for existing apps but will receive only critical fixes.
  DESC

  s.homepage     = "https://github.com/jamalping/XPFontSizeManage"
  s.documentation_url = "https://github.com/jamalping/XPFontSizeManage#readme"
  s.source       = { :git => "https://github.com/jamalping/XPFontSizeManage.git", :tag => s.version.to_s }

  s.license      = { :type => "MIT", :file => "FILE_LICENSE" }

  s.author       = { "jamalping" => "420436097@qq.com" }

  s.platform     = :ios, "9.0"
  s.swift_version = "5.0"

  s.source_files = "XPFontSizeManage/Classes/**/*"

end
