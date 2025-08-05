//
//  ExploreCard.swift
//  Challenge One App
//
//  Created by Meagan Sim on 26/5/25.
//

import SwiftUI

struct ExploreCard: View {
    var imageName: String
    var orgName: String
    var orgLink: String
    var body: some View {
        Link(destination: URL(string: orgLink)!) {
            VStack(spacing: 0) {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .clipped()
                
                Text(orgName)
                    .frame(maxWidth: 200, maxHeight: 100)
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .font(.headline)
            }
            .frame(width: 150, height: 230)
            .background(Color.white)
            .cornerRadius(20)
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .shadow(radius: 5)        }
    }
    
}
#Preview {
    //ExploreCard(imageName: "nom", orgName: "nom", orgLink: "swiftin.sg")
}


struct EnvironmentAndAnimalsCard: View {
    var body: some View{
        ScrollView (.horizontal) {
            HStack (spacing: 0){
                ExploreCard(imageName: "SOSD", orgName: "Save Our Street Dogs", orgLink: "https://sosd.org.sg/")
                ExploreCard(imageName: "SPCA", orgName: "Society for the Prevention of Cruelty to Animals", orgLink: "https://spca.org.sg/")
                ExploreCard(imageName: "SevenCleanSeas", orgName: "Seven Clean Seas", orgLink: "https://www.sevencleanseas.com/")
            }
        }
    }
}
#Preview {
    EnvironmentAndAnimalsCard()
}


struct CommunitySupportCard: View {
    var body: some View{
        ScrollView (.horizontal) {
            HStack (spacing:1){
                ExploreCard(imageName: "FaithActs", orgName: "FaithActs", orgLink: "https://www.faithacts.org.sg/")
                ExploreCard(imageName: "NTUC Health", orgName: "NTUC Health", orgLink: "https://www.faithacts.org.sg/")
                ExploreCard(imageName: "LionBefrienders", orgName: "Lion Befrienders", orgLink: "https://www.lionsbefrienders.org.sg/volunteer-opportunities/")
                
            }
        }
    }
}
#Preview {
    CommunitySupportCard()
}


struct HealthAndWellBeingCard: View {
    var body: some View {
        ScrollView (.horizontal) {
            HStack(spacing: 1){
                ExploreCard(imageName: "SAVH", orgName: "Singapore Association of the Visually Handicapped", orgLink: "https://savh.org.sg/join-us-as-volunteer/")
                ExploreCard(imageName: "SGH", orgName: "Singapore General Hospital", orgLink: "https://www.sgh.com.sg/about-us/volunteer")
                ExploreCard(imageName: "NCCS", orgName: "National Caner Centre Singapore", orgLink: "https://www.nccs.com.sg/giving/Pages/volunteer.aspx")
            }
        }
    }
}
#Preview {
    HealthAndWellBeingCard()
}


struct EducationAndTechnologyCard: View {
    var body: some View {
        ScrollView (.horizontal) {
            HStack (spacing: 1){
                ExploreCard(imageName: "SEN", orgName: "Singapore Education Network", orgLink: "https://www.sgeducationnetwork.org/volunteer-with-sen")
                ExploreCard(imageName: "SHINE", orgName: "SHINE Children & Youth Services", orgLink: "https://www.shine.org.sg/volunteer-tutor")
                ExploreCard(imageName: "NUS CSC", orgName: "NUS Students Community Service Club", orgLink: "https://nus-csc.org/teach/")
                
            }
        }
    }
}
#Preview {
    EducationAndTechnologyCard()
}
