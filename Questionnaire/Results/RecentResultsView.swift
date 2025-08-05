//
//  RecentResultsView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 26/5/25.
//

import SwiftUI

struct RecentResultsView: View {
    @State private var showSheet = false
    @State var progressValue: Float = 0.0
    @AppStorage("healthAndWellbeingScore") var healthAndWellbeingScore: Int = 0
    @AppStorage("environmentAndAnimalsScore") var environmentAndAnimalsScore: Int = 0
    @AppStorage("communitysupportScore") var communitySupportScore: Int = 0
    @AppStorage("educationAndTechnologyScore") var educationAndTechnologyScore: Int = 0
    
    func calcualteScore(score: Int) -> Float {
        let scoreArray = [healthAndWellbeingScore, environmentAndAnimalsScore, communitySupportScore, educationAndTechnologyScore]
        let biggestScore = scoreArray.max()
        if score>0{
            return Float(score)/Float(biggestScore!)
        }else{
            return 0.1
        }
    }
    
    var body: some View {
        let bars: [(score: Int, view: AnyView)] = [
            (communitySupportScore, AnyView(CommunitySupportBar(communitySupportProgress: calcualteScore(score: communitySupportScore)))),
            (educationAndTechnologyScore, AnyView(EducationAndTechnologyBar(educationAndTechnologyProgress: calcualteScore(score: educationAndTechnologyScore)))),
            (environmentAndAnimalsScore, AnyView(EnvironmentAndAnimalsBar(environmentAndAnimalsProgress: calcualteScore(score: environmentAndAnimalsScore)))),
            (healthAndWellbeingScore, AnyView(HealthAndWellbeingBar(healthAndWellbeingProgress: calcualteScore(score: healthAndWellbeingScore))))
        ]
        
        let sortedBars = bars.sorted { $0.score > $1.score }
        
        ScrollView(.horizontal) {
            HStack(spacing: 25) {
                ForEach(0..<sortedBars.count, id: \.self) { index in
                    sortedBars[index].view
                }
            }
            .padding(0)
        }
    }
}

#Preview {
    RecentResultsView()
}
