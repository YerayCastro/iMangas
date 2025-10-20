//
//  CellInformationDetail.swift
//  iMangas
//
//  Created by Yery Castro on 2/10/25.
//

import SwiftUI

struct CellInformationDetail: View {
    let label: String
    let valueLabel: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .bold()
                .padding(.top, 5)
                .accessibilityLabel(label)
            Text(valueLabel)
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityLabel(valueLabel)
        }
        .padding(.horizontal, 20)
    }
}

#Preview {
    CellInformationDetail(label: "Background", valueLabel: "Berserk won the Award for Excellence at the sixth installment of Tezuka Osamu Cultural Prize in 2002. The series has over 50 million copies in print worldwide and has been published in English by Dark Horse since November 4, 2003. It is also published in Italy, Germany, Spain, France, Brazil, South Korea, Hong Kong, Taiwan, Thailand, Poland, México and Turkey. In May 2021, the author Kentaro Miura suddenly died at the age of 54. Chapter 364 of Berserk was published posthumously on September 10, 2021. Miura would often share details about the series' story with his childhood friend and fellow mangaka Kouji Mori. Berserk resumed on June 24, 2022, with Studio Gaga handling the art and Kouji Mori's supervision.")
}
