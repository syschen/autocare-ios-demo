# iOS 开发指南（AutoCare Demo）

本文记录这个 iOS demo 的环境评估、技术选型、云端构建流程、演示方式和基本注意事项。

## 1. 本机环境评估

评估时间：2026 年 11 月左右。以下数据来自本机检查和 Apple 官方页面。

| 项目 | 现状 | 结论 |
|---|---|---|
| 芯片 | Intel Core i7-9750H | 可以开发，编译和模拟器比 Apple 芯片慢 |
| 系统 | macOS 15.3.1 (Sequoia) | 只能装支持 macOS 15.3 的 Xcode |
| 内存 | 16 GB | 偏紧，建议关闭其它大型应用 |
| 磁盘 | 约 323 GB 可用 | 足够 |
| Xcode | 未安装，只有命令行工具 | 缺少 iOS SDK 和模拟器，不能编译 iOS App |
| Swift | 6.1.2（来自命令行工具） | 可用，但不能替代 Xcode |
| 签名证书 | 0 个 | 真机运行和发布前需要配置 |

Xcode 版本需要注意：

- App Store 上的最新版 Xcode 27.2（约 3.1 GB）要求 macOS 26.6 以上，并且需要 M1 及以上芯片。这台机器两者都不满足，App Store 不会提供它。
- 本机能用的是 Xcode 16.x，需要到 Apple 开发者网站下载（需要 Apple ID 登录）。Apple 官方页面显示 Xcode 16.4 支持 macOS 15.3 到 Tahoe 26.1.x。
- 安装大小估计：安装包约 3 到 4 GB，安装后约 10 到 12 GB。模拟器运行时约 5 到 8 GB，需要在 Xcode 的 Settings > Platforms 里单独下载。以上数字是估算，下载前以实际显示为准。

## 2. 技术选型

选择原生 SwiftUI，代码放在 `autocare-flow/ios/` 目录下：

- **不影响 Android 开发**：Android 工程正在另一个会话里开发，KMP 需要改动它的 Gradle 结构，容易冲突。
- **这台机器更适合原生**：Compose Multiplatform 的 iOS 目标在 Intel 机器上编译更慢。
- **代价**：界面和业务逻辑要用 Swift 重写。demo 规模小，影响有限。后端接口仍然是共用的。

如果 Android 里有大量需要共享的业务逻辑，可以再考虑 KMP。这个决定还没有和 Android 会话确认。

## 3. 仓库和目录

- 本地目录：`/Users/ahs/kiro/autocare-flow/ios/`，它是一个独立的 Git 仓库。
- 远端仓库：https://github.com/syschen/autocare-ios-demo（公开，分支 `main`）。
- 外层仓库 `autocare-flow` 通过 `.git/info/exclude` 忽略 `ios/`，这是本地设置，不会被提交。

目录结构：

```
ios/
├── .github/workflows/ios.yml   # CI：编译、运行测试、截图、上传产物
├── AutoCareDemo/               # App 源码（SwiftUI）
├── AutoCareDemoUITests/        # UI 测试，用来截取取车子页面
├── docs/                       # README 用到的截图和本文档
├── project.yml                 # XcodeGen 工程描述，CI 里生成 .xcodeproj
└── README.md
```

不提交 `.xcodeproj`，需要时由 `project.yml` 生成。

## 4. Demo 内容

- 应用名：AutoCareDemo
- Bundle ID：`com.example.autocare.demo`（默认值，正式上架前要换成自己的域名）
- 最低支持：iOS 16.0
- 框架：SwiftUI，没有第三方依赖，没有网络请求
- 页面：
  - 首页：欢迎横幅、四个服务卡片（取车、送车、预约、维修），底部 Tab（首页、订单、门店、我的）。
  - 四个服务页面：点击卡片进入，每个页面是静态占位内容，只显示标题和一句说明。
  - 订单、门店、我的 三个 Tab 页面：目前只有静态内容或占位。

## 5. 云端构建和截图

本机没有 Xcode，所有编译和运行都在 GitHub Actions 的 macOS 机器上完成，流程如下：

1. 推送代码到 `main`，或在 GitHub 页面手动触发 `ios.yml`。
2. macOS 机器（`macos-15`，已固定版本）安装 XcodeGen，生成工程。
3. 针对 iOS 模拟器编译，不做代码签名。
4. 运行 UI 测试：启动模拟器，点击"取车"卡片，截取子页面截图。
5. 截取首页截图。
6. 把两张截图作为产物上传，名称分别为 `screenshot` 和 `car-pickup-screenshot`。

下载产物的命令：

```
export PATH="$HOME/.local/bin:$PATH"
gh run download <run-id> --repo syschen/autocare-ios-demo -n car-pickup-screenshot
```

截图只是运行结果的证据。不能替代在模拟器或真机里实际操作。

## 6. 演示方式

| 方式 | 前提 | 适用场景 |
|---|---|---|
| 看截图 | 无 | 快速展示界面。README 里已有首页和取车页的截图 |
| 模拟器现场操作 | 本机装 Xcode 16.x 和 iOS 模拟器运行时 | 现场演示跳转和返回 |
| 真机安装 | Xcode、Apple ID 签名（免费账号 7 天过期） | 在自己的手机上测试 |
| TestFlight 分发 | 付费开发者账号 | 发给别人安装测试 |

模拟器演示的步骤：

1. 用 XcodeGen 生成工程：`xcodegen generate`（需先安装 XcodeGen）。
2. 用 Xcode 打开生成的 `.xcodeproj`，选一个 iPhone 模拟器，运行。
3. 点击"取车"，进入子页面，再点左上角返回。

## 7. 流量估算（移动网络）

| 环节 | 流量 |
|---|---|
| 安装 gh 命令行工具（已完成） | 约 15 MB |
| 推送代码 | 小于 0.5 MB |
| 网页查看 CI 日志 | 每次约 1 到 2 MB |
| 下载截图产物 | 每次约 0.5 到 2 MB（截图约 115 到 765 KB） |
| Xcode 和模拟器（仅在本机安装时） | 约 10 到 12 GB，必须在 Wi-Fi 下下载 |

云端构建方式下，除了 gh 和截图，流量只有几 MB。编译用到的 Xcode、SDK 都在 GitHub 那边下载，不占你的流量。

## 8. GitHub 额度

- 公开仓库使用标准 macOS 运行器时，分钟数不计费。这是本仓库选择公开的原因。
- 如果仓库改回私有，macOS 运行器按 10 倍计算分钟，免费额度每月只能跑 20 到 40 次构建。以上数字是估算，以 GitHub 账单页面为准。

## 9. 已知问题

- 取车等子页面的返回按钮显示英文 "Back"，和中文界面不一致。未修改，可以把导航标题或返回按钮文字改为中文。
- 没有在本机编译过，所有编译检查都依赖 CI。
- Xcode 16.x 在这台 Intel 机器上的实际运行情况还没有验证。

## 10. iOS 开发基本注意事项

**账号和费用**

- 免费 Apple ID：可以在模拟器和自己的 iPhone 上运行，签名 7 天过期，设备数量有限。
- 付费开发者账号（约 99 美元/年）：可以上架 App Store 和 TestFlight。年费到期后，已上架的 App 会下架。
- Bundle ID 全局唯一，同一个 ID 只能被一个账号使用。

**开发规范**

- 隐私权限说明必须写在 `Info.plist` 里。用定位、相机、相册、通知时，缺少说明会在请求权限时崩溃，审核也会被拒。
- 网络请求默认必须使用 HTTPS。使用明文 HTTP 需要在配置里逐项开例外。
- API 密钥、证书、描述文件不要提交到 Git，放在钥匙串或 CI 的 Secrets 里。
- 不提交 `xcuserdata/`、`DerivedData/` 等 Xcode 的个人文件。

**界面规范**

- 遵守 Apple 的 Human Interface Guidelines：刘海、底部横条等安全区要留出来。
- 支持深色模式和动态字体。

**测试和上架**

- 模拟器不能测摄像头、推送通知、部分蓝牙和 NFC，也不能反映真实性能。重要功能要上真机测试。
- 有登录功能的 App 必须提供删除账号的入口，并提供隐私政策。
- 首次提交常因信息不全被拒，审核通常需要 1 到 3 天。

## 11. 下一步

- 决定是否在本机安装 Xcode 16.x，做一次本地编译和模拟器验证。
- 决定是否修改返回按钮的中文标题。
- 决定 Tab 页面的内容是否继续丰富。
- 决定是否要与 Android 会话确认共享业务逻辑（影响是否改用 KMP）。
