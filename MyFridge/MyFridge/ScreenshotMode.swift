//
//  ScreenshotMode.swift
//  MyFridge
//
//  Debug builds only: shows one screen filled with sample food so that
//  App Store screenshots can be taken automatically on a simulator.
//  Launch with `-screenshot home`, `-screenshot items` or `-screenshot edit`.
//  None of this is compiled into the App Store build.
//

#if DEBUG
import SwiftUI
import SwiftData

enum ScreenshotScreen: String {
    case home, items, edit

    static var requested: ScreenshotScreen? {
        UserDefaults.standard.string(forKey: "screenshot").flatMap(ScreenshotScreen.init)
    }
}

struct ScreenshotRootView: View {
    let screen: ScreenshotScreen

    @StateObject private var authManager = AuthenticationManager()
    @StateObject private var subscriptionManager = SubscriptionManager()
    private let container: ModelContainer
    private let featured: Item

    init(screen: ScreenshotScreen) {
        self.screen = screen
        // In memory, so sample food never mixes with real data
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: Item.self, configurations: configuration)
        let items = Self.sampleItems()
        items.forEach { container.mainContext.insert($0) }
        self.container = container
        self.featured = items[0]
    }

    var body: some View {
        Group {
            switch screen {
            case .home: ContentView()
            case .items: ItemsListView()
            case .edit: EditItemView(item: featured)
            }
        }
        .environmentObject(authManager)
        .environmentObject(subscriptionManager)
        .environmentObject(NotificationManager.shared)
        .modelContainer(container)
    }

    private static func sampleItems() -> [Item] {
        let french = Locale.preferredLanguages.first?.hasPrefix("fr") == true
        func item(_ en: String, _ fr: String, _ category: ItemCategory, days: Int, quantity: Int = 1) -> Item {
            let date = Calendar.current.date(byAdding: .day, value: days, to: Date()) ?? Date()
            return Item(name: french ? fr : en, quantity: quantity, expirationDate: date, category: category.rawValue)
        }
        return [
            item("Milk", "Lait", .dairy, days: 2),
            item("Eggs", "Œufs", .dairy, days: 12, quantity: 12),
            item("Spinach", "Épinards", .vegetables, days: 1),
            item("Carrots", "Carottes", .vegetables, days: 18, quantity: 6),
            item("Strawberries", "Fraises", .fruits, days: 3),
            item("Chicken", "Poulet", .meat, days: 2),
            item("Bread", "Pain", .bakery, days: 4)
        ]
    }
}
#endif
