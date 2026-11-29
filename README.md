# AutoCare iOS Demo

SwiftUI 静态首页 demo，4 宫格菜单：取车、送车、预约、维修。

![首页截图](docs/home-screenshot.png)

## 取车页截图

![取车详情页截图](docs/car-pickup-screenshot.png)

## 构建

工程由 XcodeGen 从 `project.yml` 生成，CI 在 GitHub Actions 的 macOS 机器上构建模拟器版本并截图（见 `.github/workflows/ios.yml`）。

- 应用名：AutoCareDemo
- Bundle ID：com.example.autocare.demo
- 最低支持：iOS 16.0
