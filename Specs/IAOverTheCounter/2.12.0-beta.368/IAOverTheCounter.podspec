Pod::Spec.new do |s|
  s.name             = 'IAOverTheCounter'
  s.version          = '2.12.0-beta.368'
  s.summary          = 'Podspec for distributing IAOverTheCounter.'
  s.homepage         = 'https://4ofthem.eu/'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Four of them LLC' => 'https://4ofthem.eu/' }
  s.source           = { :http => 'https://github.com/ihreapotheken/IA-SDK-iOS/releases/download/2.12.0-beta.368/IAOverTheCounter-2.12.0-beta.368.xcframework.zip' }
  s.ios.deployment_target = '15.0'
  s.vendored_frameworks = ['IAOverTheCounter.xcframework']
  s.dependency 'IACore', '2.12.0-beta.368'
end
