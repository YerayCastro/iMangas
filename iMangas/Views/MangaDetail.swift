//
//  MangaDetail.swift
//  iMangas
//
//  Created by Yery Castro on 1/10/25.
//

import SwiftUI
import WebKit
import SwiftData

struct MangaDetail: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var vm = MangasVM()
    @State var manga: Manga
    @State private var showEdit = false
    let navigationNamespace: Namespace.ID
    
    var body: some View {
        ScrollView {
            VStack (alignment: .leading) {
                ImageDetail(manga: manga)
                HeaderInformation(title: "Information")
                    .accessibilityLabel("Information")
                MangaInfoGroupBox(title: manga.title, information: manga.sypnosis ?? "This manga doesn't have a sypnosis.")
                    .accessibilityLabel("\(manga.title),\(manga.sypnosis ?? "This manga doesn't have a sypnosis.")")
                MangaInfoGroupBox(title: "Background", information: manga.background ?? "This manga doesn't have a background.")
                    .accessibilityLabel("Background,\(manga.background ?? "This manga doesn't have a sypnosis.")")
                HeaderInformation(title: "Technical sheet")
                ForEach(manga.authors) { author in
                    CellInformationDetail(label: "\(author.role.rawValue)", valueLabel: "\(author.firstName) \(author.lastName)")
                        .accessibilityLabel("\(author.role.rawValue),\(author.firstName) \(author.lastName)")
                }
                CellInformationDetail(label: "Title in japanese", valueLabel: manga.titleJapanese ?? "This manga doesn't have a japanese title.")
                    .accessibilityLabel("Title japanese,\(manga.titleJapanese ?? "This manga doesn't have a japanese title.")")
                CellInformationDetail(label: "Title in english", valueLabel: manga.titleEnglish ?? "This manga doesn't have a english title.")
                    .accessibilityLabel("Title in english,\(manga.titleEnglish ?? "This manga doesn't have a english title.")")
                CellInformationDetail(label: "Themes", valueLabel: "· \(manga.themes.map { $0.theme.rawValue }.joined(separator: " · "))")
                    .accessibilityLabel("Themes,\(manga.themes.map { $0.theme.rawValue }.joined(separator: " · "))")
                CellInformationDetail(label: "Demographics", valueLabel: "· \(manga.demographics.map { $0.demographic.rawValue }.joined(separator: " · "))")
                    .accessibilityLabel("Demographis,\(manga.demographics.map { $0.demographic.rawValue }.joined(separator: " · "))")
                CellInformationDetail(label: "Date", valueLabel: "Start: \(manga.startDateFormatted) - End: \(manga.endDateFormatted) - Status: \(manga.status.rawValue)")
                    .accessibilityLabel("Date,Start:\(manga.startDateFormatted),End:\(manga.endDateFormatted),Status:\(manga.status.rawValue)")
                CellInformationDetail(label: "Rating", valueLabel: "\(manga.scoreD)")
                    .accessibilityLabel("Rating,\(manga.scoreD)")
                
            }
            .toolbar {
                ToolbarItemGroup(placement: .confirmationAction) {
                    NavigationLink {
                        WebView(url: manga.formattedURL)
                            .navigationTransition(.zoom(sourceID: manga, in: navigationNamespace))
                    } label: {
                        Image(systemName: "link")
                    }
                    Button {
                        vm.addFavorite(manga: manga, modelContext: modelContext)
                        dismiss()
                    } label: {
                        Image(systemName: "plus")
                            .accessibilityLabel("Add")
                    }
                }
            }
        }
        .appGradientBackground()
        .ignoresSafeArea()
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    @Previewable @Namespace var navigationNamespace
    NavigationStack {
        MangaDetail(manga: .test, navigationNamespace: navigationNamespace)
            .environment(MangasVM.preview)
        
    }
    
}

