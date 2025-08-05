//
//  MyExperienceView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 26/5/25.
//

import SwiftUI
import PhotosUI

struct MyExperienceView: View {

    @State var startDate: Date
    @State var endDate: Date
    
    @State var selectedImageData: [Data]?
    
    @State var eventTitle: String
    @State var location: String
    @State var organisation: String
    @State var reflection: String
    @State var feeling: Int
    @State var hours: Int
    let feelings = ["🙁", "😐", "🙂", "😀","😄"] //another array

    var body: some View {
        NavigationStack{
            List{
                HStack (spacing:15) {
                    VStack (alignment: .leading){
                        Text("\(startDate.formatted(date: .numeric, time: .omitted))")
                            .font(.system(size:16))
                            .padding(.vertical, 3)
                        
                        Text("to \(endDate.formatted(date: .numeric, time: .omitted))")
                            .font(.system(size:16))
                        
                        Text ("Hours: \(hours)")
                            .font(.system(size:16))
                            .padding(.vertical, 3)
                    }
                    VStack (alignment: .leading){
                        Text("Organisation: \(organisation)")
                            .font(.system(size:16))
                            .padding(.vertical, 3)
                        
                        Text("Where: \(location)")
                            .font(.system(size:16))
                        
                        Text ("Feeling: \(feelings[feeling])")
                            .font(.system(size:16))
                            .padding(.vertical, 3)

                    }
                }
                if let selectedImageData,!selectedImageData.isEmpty {
                    VStack{
                        HStack (alignment: .top){
                            if selectedImageData.count > 0 {
                                Image(uiImage: UIImage(data: (selectedImageData[0])) ?? UIImage())
                                    .resizable()
                                    .frame(width: 210, height: 210)
                                    .aspectRatio(contentMode: .fit)
                            } else {
                                Spacer()
                            }
                            VStack (spacing: 10) {
                                if selectedImageData.count > 1 {
                                    Image(uiImage: UIImage(data: (selectedImageData[1])) ?? UIImage())
                                        .resizable()
                                        .frame (width: 100, height: 100)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer() //so if there is no image uploaded it will just leave a space there and the formatting wont be wonky
                                }
                                if selectedImageData.count > 2 {
                                    Image(uiImage: UIImage(data: (selectedImageData[2])) ?? UIImage())
                                        .resizable()
                                        .frame (width: 100, height: 100)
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
                                    .frame (width: 100, height: 100)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                            if selectedImageData.count > 4 {
                                Image(uiImage: UIImage(data: (selectedImageData[4])) ?? UIImage())
                                    .resizable()
                                    .frame (width: 100, height: 100)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                            if selectedImageData.count > 5 {
                                Image(uiImage: UIImage(data: (selectedImageData[5])) ?? UIImage())
                                    .resizable()
                                    .frame (width: 100, height: 100)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                        }
                    }
                }
                Text("\(reflection)")
            }
            .navigationTitle("\(eventTitle)")
        }
    }
}

#Preview {
    @Previewable @State var startDate: Date = Date()
    @Previewable @State var endDate: Date = Date()
    @Previewable @State var selectedImageData: [Data]?
    
    @Previewable @State var eventTitle: String = "Event Title"
    @Previewable @State var location: String = "Apple Innovis"
    @Previewable @State var organisation: String = "IDK"
    @Previewable @State var reflection: String = "paul hudson my smash daddy"
    @Previewable @State var feeling: Int = 0
    @Previewable @State var hours: Int = 3
    
    MyExperienceView(startDate: startDate, endDate: endDate, selectedImageData: selectedImageData, eventTitle: eventTitle, location: location, organisation: organisation, reflection: reflection, feeling: feeling, hours: hours)
}
