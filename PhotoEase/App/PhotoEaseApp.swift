import SwiftUI

@main
struct PhotoEaseApp: App {
    @StateObject private var navigation = Navigation()
    var body: some Scene {
        WindowGroup {
            if CommandLine.arguments.contains("UITest-PhotoDetail") {
                NavigationStack {
                    PhotoDetailView(photo: .preview)
                        .environment(\.managedObjectContext, DataBaseManager.preview.container.viewContext)
                        .environment(\.navigation, navigation)
                }
            } else {
                NavigationStack(path: $navigation.path) {
                    PhotoListView()
                        .environment(\.managedObjectContext, DataBaseManager.shared.container.viewContext)
                        .environment(\.navigation, navigation)
                }
            }
        }
    }
}
