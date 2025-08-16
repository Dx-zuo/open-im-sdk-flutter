#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_openim_sdk.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_openim_sdk'
  s.version          = '0.0.1'
  s.summary          = 'A new Flutter project.'
  s.description      = <<-DESC
A new Flutter project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  
  s.ios.deployment_target = '11.0'
  s.osx.deployment_target = '11.5'
  
  s.static_framework = true
  s.library = 'resolv'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
  
  # Default subspec
  s.default_subspec = 'Core'
  
  # Core subspec with Flutter plugin files
  s.subspec 'Core' do |core|
    core.source_files = 'Classes/**/*.{h,m,swift}'
    core.public_header_files = 'Classes/**/*.h'
    
    core.ios.dependency 'Flutter'
    core.osx.dependency 'FlutterMacOS'
    
    core.dependency 'flutter_openim_sdk/OpenIMSDK'
  end
  
  # OpenIMSDK subspec with local framework
  s.subspec 'OpenIMSDK' do |sdk|
    sdk.ios.vendored_frameworks = 'OpenIMSDKCore/Framework/OpenIMCore.xcframework'
    sdk.osx.vendored_frameworks = 'OpenIMSDKCore/Framework/OpenIMCore.xcframework'
    
    # Include headers for development
    sdk.source_files = 'OpenIMSDKCore/Headers/*.h'
    sdk.public_header_files = 'OpenIMSDKCore/Headers/*.h'
    
    # Preserve directory structure
    sdk.preserve_paths = 'OpenIMSDKCore/Framework/**/*'
    
    # Framework search paths
    sdk.xcconfig = {
      'FRAMEWORK_SEARCH_PATHS' => '$(PODS_ROOT)/flutter_openim_sdk/OpenIMSDKCore/Framework'
    }
  end
end