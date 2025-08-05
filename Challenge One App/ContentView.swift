//
//  ContentView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 17/5/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showSheet = false
    @State private var showSheet2 = false
    @State private var events: [Events] = []
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("healthAndWellbeingScore") var healthAndWellbeingScore: Int = 0
    @AppStorage("environmentAndAnimalsScore") var environmentAndAnimalsScore: Int = 0
    @AppStorage("communitysupportScore") var communitySupportScore: Int = 0
    @AppStorage("educationAndTechnologyScore") var educationAndTechnologyScore: Int = 0
    
    func getCard()->AnyView{
        let scoreArray = [healthAndWellbeingScore, environmentAndAnimalsScore, communitySupportScore, educationAndTechnologyScore]
        let biggestScore = scoreArray.max()
        switch biggestScore {
        case healthAndWellbeingScore:
            return AnyView(HealthAndWellBeingCard())
            
        case environmentAndAnimalsScore:
            return AnyView(EnvironmentAndAnimalsCard())
            
        case communitySupportScore:
            return AnyView(CommunitySupportCard())
            
        default:
            return AnyView(EducationAndTechnologyCard())
        }
    }
    var body: some View {
        NavigationView{
            if isLoggedIn == false{
                IntroView()
            }else{
                
                ZStack (alignment: .bottom){
                    List{
                        Section("Recents"){
                            RecentResultsView()
                                .onTapGesture {
                                    showSheet2 = true
                                }
                                .sheet(isPresented: $showSheet2) {
                                    NavigationStack{
                                        ResultsView()
                                    }
                                }
                        }
                        Section ("Explore"){
                            getCard()
                        }
                        Section ("Experiences"){
                            ForEach(events) { event in
                                RecentExperiencesView(events: [], selectedImageData: event.selectedImageData, eventTitle: event.eventTitle, reflection: event.reflection, startDate: event.startDate, endDate: event.endDate, location: event.location, organisation: event.organisation, feeling: event.feeling, hours: event.hours)
                                    .frame(width: 330, height: 400)
                            }
                        }.onAppear{
                            print(isLoggedIn)
                        }
                        
                    }
                    .navigationTitle("Welcome")
                    Button(action: {
    showSheet = true
            
                    }) {
                        ZStack {
                            Circle()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.gray)
                            Text("+")
                                .foregroundStyle(.black)
                                .font(.headline)
                        }
                    }
                    
                    .sheet(isPresented: $showSheet) {
                        CreateEventView{ newEvent in events.append(newEvent)
                        }
                    }
                }
                
            }}
    }
}



#Preview {
    ContentView()
}
