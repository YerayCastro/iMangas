//
//  MangaDetail.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI

struct MangaDetail: View {
    @Environment(MangasVM.self) var vm
    var body: some View {
        List {
            ForEach(vm.mangas.mangas) { manga in
                Text(manga.title)
            }
        }
    }
}

#Preview {
    MangaDetail()
        .environment(MangasVM.preview)
}
