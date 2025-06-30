import SwiftUI

@main
struct PhotoEaseApp: App {
    @StateObject private var navigation = Navigation()
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigation.path) {
                PhotoListView()
                    .environment(\.managedObjectContext, DataBaseManager.shared.container.viewContext)
                    .environment(\.navigation, navigation)
            }
        }
    }
}
