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

  s.default_subspecs = 'Core'
end
