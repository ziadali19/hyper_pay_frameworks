Pod::Spec.new do |s|
  s.name             = 'HyperPayFrameworks'
  s.version          = '1.0.0'
  s.summary          = 'HyperPay iOS binary frameworks (OPPWAMobile + ipworks3ds_sdk).'
  s.description      = <<-DESC
Vendored xcframeworks required by the hyper_pay Flutter plugin:
  - OPPWAMobile.xcframework
  - ipworks3ds_sdk.xcframework (deploy / production build)
                       DESC
  s.homepage         = 'https://github.com/ziadali19/hyper_pay_frameworks'
  s.license          = { :type => 'Proprietary', :text => 'Distributed under the HyperPay SDK license.' }
  s.author           = { 'Valu' => 'zshahin@valu.com.eg' }


  s.source           = {
    :git => 'https://github.com/ziadali19/hyper_pay_frameworks.git',
    :tag => s.version.to_s
  }

  s.platform         = :ios, '13.0'
  s.swift_version    = '5.0'

  s.vendored_frameworks = 'OPPWAMobile.xcframework', 'ipworks3ds_sdk.xcframework'
  s.preserve_paths      = '*.xcframework'

  s.pod_target_xcconfig = {
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386'
  }
end
