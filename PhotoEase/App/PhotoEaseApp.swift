import SwiftUI

@main
struct PhotoEaseApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                PhotoListView()
                    .environment(\.managedObjectContext, DataBaseManager.shared.container.viewContext)
            }
        }
    }
}
