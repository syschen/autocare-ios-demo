import SwiftUI

// Light palette mirrored from android/app/src/main/java/com/autocareflow/shop/ui/theme/Theme.kt (Tech object).
// Change values here to restyle the whole app.
private enum Style {
    static let background = Color(red: 244.0 / 255, green: 246.0 / 255, blue: 1.0) // #F4F6FF
    static let surface = Color(red: 1.0, green: 1.0, blue: 1.0) // #FFFFFF
    static let ink = Color(red: 15.0 / 255, green: 23.0 / 255, blue: 42.0 / 255) // #0F172A
    static let inkSoft = Color(red: 71.0 / 255, green: 85.0 / 255, blue: 105.0 / 255) // #475569
    static let line = Color(red: 226.0 / 255, green: 232.0 / 255, blue: 240.0 / 255) // #E2E8F0
    static let indigo = Color(red: 79.0 / 255, green: 70.0 / 255, blue: 229.0 / 255) // #4F46E5
    static let violet = Color(red: 124.0 / 255, green: 58.0 / 255, blue: 237.0 / 255) // #7C3AED
    static let cyan = Color(red: 6.0 / 255, green: 182.0 / 255, blue: 212.0 / 255) // #06B6D4
    static let indigoContainer = Color(red: 224.0 / 255, green: 231.0 / 255, blue: 1.0) // #E0E7FF

    static let accentGradient = LinearGradient(
        colors: [Style.indigo, Style.violet, Style.cyan],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let cornerRadius: CGFloat = 16
    static let shadowColor = Color.black.opacity(0.08)
    static let shadowRadius: CGFloat = 8
    static let shadowY: CGFloat = 3

    static let gridSpacing: CGFloat = 16
    static let sectionSpacing: CGFloat = 24
    static let outerPadding: CGFloat = 20
}

struct MenuItem: Identifiable {
    let title: String
    let systemImage: String

    var id: String { title }
}

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("首页", systemImage: "house.fill") }
            PlaceholderView(title: "订单", text: "订单页为静态占位，暂无数据。")
                .tabItem { Label("订单", systemImage: "list.clipboard.fill") }
            PlaceholderView(title: "门店", text: "门店页为静态占位，暂无数据。")
                .tabItem { Label("门店", systemImage: "mappin.and.ellipse") }
            PlaceholderView(title: "我的", text: "我的页为静态占位，暂无数据。")
                .tabItem { Label("我的", systemImage: "person.crop.circle.fill") }
        }
        .tint(Style.indigo)
        .toolbarBackground(Style.surface, for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
    }
}

private struct HomeView: View {
    private let items = [
        MenuItem(title: "取车", systemImage: "car.fill"),
        MenuItem(title: "送车", systemImage: "box.truck.fill"),
        MenuItem(title: "预约", systemImage: "calendar"),
        MenuItem(title: "维修", systemImage: "wrench.and.screwdriver.fill"),
    ]

    private let columns = [
        GridItem(.flexible(), spacing: Style.gridSpacing),
        GridItem(.flexible(), spacing: Style.gridSpacing),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Style.sectionSpacing) {
                    header
                    hero
                    VStack(alignment: .leading, spacing: Style.gridSpacing) {
                        Text("常用服务")
                            .font(.headline.weight(.semibold))
                            .foregroundStyle(Style.ink)
                        LazyVGrid(columns: columns, spacing: Style.gridSpacing) {
                            ForEach(items) { item in
                                NavigationLink {
                                    ModuleDetailView(item: item)
                                } label: {
                                    ModuleTile(item: item)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(Style.outerPadding)
            }
            .background(Style.background.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("汽车服务")
                .font(.title2.weight(.bold))
                .foregroundStyle(Style.ink)
            Text("您的爱车，一站式服务")
                .font(.subheadline)
                .foregroundStyle(Style.inkSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("欢迎使用")
                .font(.headline.weight(.semibold))
            Text("选择下方服务，查看详情。")
                .font(.subheadline)
        }
        .foregroundStyle(Color.white)
        .padding(Style.outerPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Style.accentGradient, in: RoundedRectangle(cornerRadius: Style.cornerRadius))
    }
}

private struct ModuleTile: View {
    let item: MenuItem

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: item.systemImage)
                .font(.system(size: 32, weight: .semibold))
                .foregroundStyle(Style.indigo)
                .frame(width: 72, height: 72)
                .background(Style.indigoContainer, in: Circle())
            Text(item.title)
                .font(.headline.weight(.semibold))
                .foregroundStyle(Style.ink)
        }
        .frame(maxWidth: .infinity, minHeight: 140)
        .background(
            RoundedRectangle(cornerRadius: Style.cornerRadius)
                .fill(Style.surface)
                .shadow(color: Style.shadowColor, radius: Style.shadowRadius, x: 0, y: Style.shadowY)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Style.cornerRadius)
                .stroke(Style.line, lineWidth: 1)
        )
    }
}

private struct ModuleDetailView: View {
    let item: MenuItem

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: item.systemImage)
                .font(.system(size: 48, weight: .semibold))
                .foregroundStyle(Style.indigo)
                .frame(width: 120, height: 120)
                .background(Style.indigoContainer, in: Circle())
            Text(item.title)
                .font(.title2.weight(.bold))
                .foregroundStyle(Style.ink)
            Text("这里是\(item.title)的静态占位页，暂无实际功能。")
                .font(.subheadline)
                .foregroundStyle(Style.inkSoft)
                .multilineTextAlignment(.center)
        }
        .padding(Style.outerPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Style.background.ignoresSafeArea())
        .navigationTitle(item.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct PlaceholderView: View {
    let title: String
    let text: String

    var body: some View {
        VStack(spacing: 12) {
            Text(title)
                .font(.title2.weight(.bold))
                .foregroundStyle(Style.ink)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Style.inkSoft)
                .multilineTextAlignment(.center)
        }
        .padding(Style.outerPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Style.background.ignoresSafeArea())
    }
}
