//
//  ResultsView.swift
//  challenge1 app
//
//  Created by Phoebe Sim on 17/5/25.
//

//
//  ResultsView.swift
//  challenge1
//
//  Created by Mustafa Topiwala on 1/6/25.
//

import SwiftUI

struct ResultsView: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @State private var showSheet2: Bool = false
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
        VStack {
            Text ("This shows how comaptibility percentage of which type of volunteering is best for you.")
                .padding()
                .padding(.bottom, 30)
                .multilineTextAlignment(.leading)
            
            HStack {
                VStack (spacing: 30) {
                    VStack {
                        CommunitySupportBar(communitySupportProgress: calcualteScore(score: communitySupportScore))
                        
                    }.padding()
                    VStack {
                        EducationAndTechnologyBar(educationAndTechnologyProgress: calcualteScore(score: educationAndTechnologyScore))
                        
                    }
                }
                VStack (spacing: 30) {
                    VStack {
                        EnvironmentAndAnimalsBar(environmentAndAnimalsProgress: calcualteScore(score: environmentAndAnimalsScore))
                        
                    }.padding()
                    VStack {
                        HealthAndWellbeingBar(healthAndWellbeingProgress: calcualteScore(score: healthAndWellbeingScore))
                        
                    }
                }
            }
            
        }
        .navigationBarBackButtonHidden(true)
        .navigationTitle ("Your Results")
        .toolbar{
            ToolbarItem(placement: .topBarLeading) {
                Button{
                    isLoggedIn = true
                } label: {
                    Image(systemName: "house")
                }
            }
        }
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink{
                    QuestionView()
                } label: {
                    Text ("Take the questionnaire again")
                }
            }
        }
    }
}


#Preview {
    ResultsView()
}
