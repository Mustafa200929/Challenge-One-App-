//
//  RecentExperiencesView.swift
//  Challenge 1 App
//
//  Created by Yang Yihan on 31/5/25.
//

import SwiftUI
import PhotosUI

struct RecentExperiencesView: View {
    
    @State private var showSheet = false
    @State var events: [Events] = []
    
    
    @State var selectedImageData: [Data]?
    
    @State var eventTitle: String
    @State  var reflection: String
    
  
    @State var startDate = Date()
    @State var endDate = Date()
    @State var location: String
    @State var organisation: String
    @State var feeling: Int
    @State var hours: Int
    
    var body: some View {
        Button (action:{
            showSheet = true
        }) {
            VStack {
                GeometryReader{ proxy in
                    let x = (proxy.size.width - 20) / 3
                    
                    if let selectedImageData, !selectedImageData.isEmpty {
                        VStack{
                            HStack (alignment: .top){
                                if selectedImageData.count > 0 {
                                    Image(uiImage: UIImage(data: (selectedImageData[0])) ?? UIImage())
                                        .resizable()
                                        .frame(width: 2 * x + 10, height: 2 * x + 10)
                                        .aspectRatio(contentMode: .fit)
                                } else {
                                    Spacer()
                                }
                                VStack (spacing: 10) {
                                    if selectedImageData.count > 1 {
                                        Image(uiImage: UIImage(data: (selectedImageData[1])) ?? UIImage())
                                            .resizable()
                                            .frame(width: x, height: x)
                                            .aspectRatio(contentMode: .fit)
                                    } else{
                                        Spacer()
                                    }
                                    if selectedImageData.count > 2 {
                                        Image(uiImage: UIImage(data: (selectedImageData[2])) ?? UIImage())
                                            .resizable()
                                            .frame(width: x, height: x)
                                            .aspectRatio(contentMode: .fit)
                                    } else{
                                        Spacer()
                                    }
                                }
                            }
                            HStack {
                                if selectedImageData.count > 3 {
                                    Image(uiImage: UIImage(data: (selectedImageData[3])) ?? UIImage())
                                        .resizable()
                                        .frame(width: x, height: x)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer()
                                }
                                if selectedImageData.count > 4 {
                                    Image(uiImage: UIImage(data: (selectedImageData[4])) ?? UIImage())
                                        .resizable()
                                        .frame(width: x, height: x)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer()
                                }
                                if selectedImageData.count > 5 {
                                    Image(uiImage: UIImage(data: (selectedImageData[5])) ?? UIImage())
                                        .resizable()
                                        .frame(width: x, height: x)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer()
                                }
                            }
                            
                        }
                    }
                }
                .aspectRatio(1, contentMode: .fit)
                .padding()
                VStack (alignment:.leading){
                    Text(eventTitle)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 23)
                        .foregroundColor(.black)
                        .font(.headline)
                        .lineLimit(1)
                        .multilineTextAlignment(.leading)
                    Text(reflection)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 23)
                        .padding(.bottom, 15)
                        .foregroundColor(.black)
                        .lineLimit(3)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(width: 300, height: 400)
            .background(Color.white)
            .cornerRadius(20)
            .shadow(radius: 5)
            .padding(5)
        }
        .sheet(isPresented: $showSheet) {
            MyExperienceView (startDate: startDate, endDate: endDate, selectedImageData: selectedImageData, eventTitle: eventTitle, location: location, organisation: organisation, reflection: reflection, feeling: feeling, hours: hours)
            }
        }
    }





#Preview {
    
    
    
    @Previewable @State var startDate: Date = Date()
    @Previewable @State var endDate: Date = Date()
    @Previewable @State var selectedImageData: [Data]? = []
    @Previewable @State  var eventTitle: String = "Event Title"
    @Previewable @State  var location: String = "Apple Innovis"
    @Previewable @State  var organisation: String = "IDK"
    @Previewable @State  var reflection: String = "paul hudson my smash daddy"
    @Previewable @State  var feeling: Int = 0
    @Previewable @State var hours: Int = 3
    
    RecentExperiencesView(events: [], selectedImageData: selectedImageData, eventTitle: eventTitle, reflection: reflection, startDate: startDate, endDate: endDate, location: location, organisation: organisation, feeling: feeling, hours: hours)
}
