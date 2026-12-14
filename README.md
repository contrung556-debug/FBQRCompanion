# FBQR Companion

Ứng dụng iOS độc lập viết bằng SwiftUI.

## Tính năng
- Nhập văn bản, sao chép và đọc tiếng Việt bằng giọng nói hệ thống.
- Tự quản lý danh sách tên, nhập số bạn chung và sắp xếp theo số lượng.
- Giao diện OLED tối.
- GitHub Actions tự build ứng dụng cho iOS Simulator.

## Build
Cần macOS, Xcode và XcodeGen:
```sh
brew install xcodegen
xcodegen generate
xcodebuild -project FBQRCompanion.xcodeproj -scheme FBQRCompanion -sdk iphonesimulator -configuration Debug -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

Artifact .app dùng cho Simulator, chưa phải IPA cài trên iPhone. Phát hành lên thiết bị cần chứng chỉ ký và provisioning profile Apple.

Ứng dụng không can thiệp ứng dụng Facebook, không tự lấy dữ liệu tài khoản, không xem Story riêng tư hoặc tự động tương tác. Danh sách do người dùng nhập.
