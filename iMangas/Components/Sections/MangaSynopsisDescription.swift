//
//  MangaSynopsisDescription.swift
//  iMangas
//
//  Created by Yery Castro on 3/10/25.
//

import SwiftUI

struct MangaSynopsisDescription: View {
    @Binding var information: String
    var body: some View {
        ConcentricRectangle()
               .fill(.clear)
               .padding()
               .ignoresSafeArea()
               .presentationDetents([.medium, .large])
               .overlay {
                   if !information.isEmpty {
                       Text(information)
                           .font(.body)
                           .bold()
                           .accessibilityLabel(information)
                           .padding()
                       Spacer()
                   } else {
                       Text("This manga doesn't have a sypnosis.")
                           .font(.body)
                           .bold()
                           .accessibilityLabel("This manga doesn't have a sypnosis.")
                           .padding()
                       Spacer()
                   }
               }
    }
}

#Preview {
    MangaSynopsisDescription(information: .constant("Guts, a former mercenary now known as the \"Black Swordsman,\" is out for revenge. After a tumultuous childhood, he finally finds someone he respects and believes he can trust, only to have everything fall apart when this person takes away everything important to Guts for the purpose of fulfilling his own desires. Now marked for death, Guts becomes condemned to a fate in which he is relentlessly pursued by demonic beings.\n\nSetting out on a dreadful quest riddled with misfortune, Guts, armed with a massive sword and monstrous strength, will let nothing stop him, not even death itself, until he is finally able to take the head of the one who stripped him—and his loved one—of their humanity.\n\n[Written by MAL Rewrite]\n\nIncluded one-shot:\nVolume 14: Berserk: The Prototype"))
}

