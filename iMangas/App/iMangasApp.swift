//
//  iMangasApp.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI
import SwiftData
import Observation

@main
struct iMangasApp: App {
    @State var vm = MangasVM()
    var body: some Scene {
        WindowGroup {
            TabViewMain()
                .environment(vm)
        }
        .modelContainer(for: Favorite.self)
    }
}

