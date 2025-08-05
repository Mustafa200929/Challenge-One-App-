//
//  QuestionView.swift
//  Challenge One App
//
//  Created by Mustafa on 2/6/25.
//

import SwiftUI

struct QuestionView: View {
    
    @AppStorage("healthAndWellbeingScore") var healthAndWellbeingScore: Int = 0
    @AppStorage("environmentAndAnimalsScore") var environmentAndAnimalsScore: Int = 0
    @AppStorage("communitysupportScore") var communitySupportScore: Int = 0
    @AppStorage("educationAndTechnologyScore") var educationAndTechnologyScore: Int = 0
    @State var nextPage: Bool = false
    let questions = questionsData
    var index: Int = 0
    var body: some View {
        
        NavigationStack{
            VStack(){
                Text("Question \(index+1) of 10")
                    .padding(.bottom, 30)
                ProgressView(value: Double(index), total: 10).padding().accentColor(.pink)
                
                Text(questions[index].question)
                    .padding(.bottom, 10)
                    .frame( maxWidth:325, maxHeight: .infinity, alignment: .bottomLeading)
                    .font(.system(size: 20))
                    .bold()
                
                
                ForEach(questions[index].options){ option in
                    if index == 9{
                        NavigationLink{
                            ResultsView()
                        }label: {
                            Text(option.text)
                                .padding()
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity, minHeight: 90)
                                .background(Color.pink)
                                .clipShape(Rectangle())
                                .cornerRadius(.infinity)
                        }.padding(.bottom,30).simultaneousGesture(TapGesture().onEnded{
                            switch option.category{
                            case .healthAndWellbeing:
                                healthAndWellbeingScore += option.points
                            case .communitySupport:
                                communitySupportScore += option.points
                            case .environmentAndAnimals:
                                environmentAndAnimalsScore += option.points
                            case .educationAndTechnology:
                                educationAndTechnologyScore += option.points
                            }
                            
                            //debugging purposes  print("Health: \(healthAndWellbeingScore), Community: \(communitySupportScore), Environment: \(environmentAndAnimalsScore), Education: \(educationAndTechnologyScore) ")
                        })
                    }else{
                        NavigationLink{
                            QuestionView(index: index+1)
                        } label: {
                            Text(option.text)
                                .padding()
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity, minHeight: 90)
                                .background(Color.pink)
                                .clipShape(Rectangle())
                                .cornerRadius(.infinity)
                        }.padding(.bottom,30).simultaneousGesture(TapGesture().onEnded{
                            switch option.category{
                            case .healthAndWellbeing:
                                healthAndWellbeingScore += option.points
                            case .communitySupport:
                                communitySupportScore += option.points
                            case .environmentAndAnimals:
                                environmentAndAnimalsScore += option.points
                            case .educationAndTechnology:
                                educationAndTechnologyScore += option.points
                            }
                            
                            //debugging purposes  print("Health: \(healthAndWellbeingScore), Community: \(communitySupportScore), Environment: \(environmentAndAnimalsScore), Education: \(educationAndTechnologyScore) ")
                        })
                    }
                }
                Spacer()
            }.padding()
                .navigationBarBackButtonHidden(true)
        }.onAppear{
            if index == 0 {
                communitySupportScore = 0
                healthAndWellbeingScore = 0
                environmentAndAnimalsScore = 0
                educationAndTechnologyScore = 0
            }
        }
    }
}


#Preview{
    QuestionView(index: 0)
}
