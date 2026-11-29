import SwiftUI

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
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(items) { item in
                VStack(spacing: 12) {
                    Image(systemName: item.systemImage)
                        .font(.system(size: 36))
                    Text(item.title)
                        .font(.headline)
                }
                .frame(maxWidth: .infinity, minHeight: 130)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
        .padding(16)
    }
}
