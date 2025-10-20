//
//  MangaInfoGroupBox.swift
//  iMangas
//
//  Created by Yery Castro on 2/10/25.
//

import SwiftUI

struct MangaInfoGroupBox: View {
    let title: String
    @State var information: String
    @State var showDescription = false
    @Namespace private var navigationNamespace
    
    var body: some View {
        GroupBox {
            HStack(alignment: .lastTextBaseline) {
                if !information.isEmpty {
                    Text(information)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(3)
                        .accessibilityLabel(information)
                        .overlay(alignment: .bottomTrailing) {
                            Circle()
                                .frame(width: 30, height: 30)
                                .foregroundStyle(.ultraThinMaterial.opacity(0.8))
                                .blur(radius: 5)
                                .overlay(alignment: .bottomTrailing) {
                                    Button {
                                        showDescription.toggle()
                                    } label: {
                                        Text("MÁS")
                                            .font(.footnote)
                                            .bold()
                                            .accessibilityLabel("MÁS")
                                    }
                                    .matchedTransitionSource(id: "MÁS", in: navigationNamespace)
                                }
                        }
                } else {
                    Text("this manga doesn't have a sypnosis")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(3)
                        .accessibilityLabel("this manga doesn't have a sypnosis")
                        .overlay(alignment: .bottomTrailing) {
                            Circle()
                                .frame(width: 30, height: 30)
                                .foregroundStyle(.ultraThinMaterial.opacity(0.8))
                                .blur(radius: 5)
                                .overlay(alignment: .bottomTrailing) {
                                    Button {
                                        showDescription.toggle()
                                    } label: {
                                        Text("MÁS")
                                            .font(.footnote)
                                            .bold()
                                            .accessibilityLabel("MÁS")
                                    }
                                    .matchedTransitionSource(id: "MÁS", in: navigationNamespace)
                                }
                        }
                }
            }
        } label: {
            Text(title)
                .font(.title3)
                .bold()
        }
        .padding()
        .sheet(isPresented: $showDescription) {
            MangaSynopsisDescription(information: $information)
                .navigationTransition(
                    .zoom(sourceID: "MÁS", in: navigationNamespace)
                )
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    MangaInfoGroupBox(title: "Berserk", information: "Guts, a former mercenary now known as the \"Black Swordsman,\" is out for revenge. After a tumultuous childhood, he finally finds someone he respects and believes he can trust, only to have everything fall apart when this person takes away everything important to Guts for the purpose of fulfilling his own desires. Now marked for death, Guts becomes condemned to a fate in which he is relentlessly pursued by demonic beings.\n\nSetting out on a dreadful quest riddled with misfortune, Guts, armed with a massive sword and monstrous strength, will let nothing stop him, not even death itself, until he is finally able to take the head of the one who stripped him—and his loved one—of their humanity.\n\n[Written by MAL Rewrite]\n\nIncluded one-shot:\nVolume 14: Berserk: The Prototype")
}
