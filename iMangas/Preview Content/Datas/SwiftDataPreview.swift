//
//  SwiftDataPreview.swift
//  iMangas
//
//  Created by Yery Castro on 2/10/25.
//

import SwiftUI
import SwiftData

@MainActor
var testModelContainer: ModelContainer = {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Favorite.self, configurations: config)
        
        let favoriteTest = Favorite(id: 2, image: URL(string: "https://cdn.myanimelist.net/images/manga/1/157897l.jpg"), title: "Berserk", score: 9.47)
        
        container.mainContext.insert(favoriteTest)
        return container
    } catch {
        fatalError("Error creando la base de datos para preview.")
    }
}()

struct SampleData: PreviewModifier {
    static func makeSharedContext() async throws -> ModelContainer {
        let schema = Schema([Favorite.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Favorite.self, configurations: modelConfiguration)
        
        let favoriteTest = Favorite(id: 2, image: URL(string: "https://cdn.myanimelist.net/images/manga/1/157897l.jpg"), title: "Berserk", score: 9.47)
        let favoriteTest2 = Favorite(id: 6, image: URL(string: "https://cdn.myanimelist.net/images/manga/1/157897l.jpg"), title: "Dragon Ball", score: 9.80)
        container.mainContext.insert(favoriteTest)
        container.mainContext.insert(favoriteTest2)
        
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    @MainActor static var sampleData: Self = .modifier(SampleData())
}
