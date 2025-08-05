//
//  ChartView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 19/5/25.
//

import SwiftUI
import Charts

struct MoneySpent: Identifiable {
    var id = UUID()
    var idk: String
    var money: Double
}
struct ChartView: View {
    var data = [
        MoneySpent(idk: "money left", money: 10),
        MoneySpent (idk: "money spent", money: 15)
    ]
    var body: some View {
        Chart{
            ForEach (data) { d in
                SectorMark (angle:.value ("", d.money))
                    .foregroundStyle(by: .value("Category", d.idk))
                    .annotation(position: .overlay) {
                        Text(d.idk)
                    }
            }
        }
    }
}

#Preview {
    ChartView()
}
