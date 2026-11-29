import SwiftUI

// Light automotive palette. Change values here to restyle the whole screen.
private enum Style {
    static let screenBackground = Color(red: 242.0 / 255, green: 243.0 / 255, blue: 245.0 / 255) // #F2F3F5
    static let tileFill = Color(red: 1.0, green: 1.0, blue: 1.0) // #FFFFFF
    static let labelText = Color(red: 28.0 / 255, green: 30.0 / 255, blue: 34.0 / 255) // #1C1E22
    static let iconTint = Color(red: 31.0 / 255, green: 78.0 / 255, blue: 121.0 / 255) // #1F4E79

    static let cornerRadius: CGFloat = 16
    static let shadowColor = Color.black.opacity(0.08)
    static let shadowRadius: CGFloat = 8
    static let shadowY: CGFloat = 3

    static let gridSpacing: CGFloat = 16
    static let outerPadding: CGFloat = 20
}

struct MenuItem: Identifiable {
    let title: String
    let systemImage: String

    var id: String { title }
}

struct ContentView: View {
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
        LazyVGrid(columns: columns, spacing: Style.gridSpacing) {
            ForEach(items) { item in
                VStack(spacing: 12) {
                    Image(systemName: item.systemImage)
                        .font(.system(size: 40))
                        .foregroundStyle(Style.iconTint)
                    Text(item.title)
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(Style.labelText)
                }
                .frame(maxWidth: .infinity, minHeight: 130)
                .background(
                    RoundedRectangle(cornerRadius: Style.cornerRadius)
                        .fill(Style.tileFill)
                        .shadow(color: Style.shadowColor, radius: Style.shadowRadius, x: 0, y: Style.shadowY)
                )
            }
        }
        .padding(Style.outerPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Style.screenBackground.ignoresSafeArea())
    }
}
