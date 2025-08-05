//
//  CreateEventView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 17/5/25.
//

import SwiftUI
import PhotosUI

struct CreateEventView: View {
    
    @Environment(\.dismiss) var dismiss //for dissmissing the sheet view
    
    @State var startDate = Date()
    @State var endDate = Date() //for the date picker
    
    @State var selectedImageData: [Data]?
    // square brackets ->images uploaded are in an array
    
    @State private var eventTitle = ""
    @State private var location = ""
    @State private var organisation = ""
    @State private var reflection = ""
    @State private var feeling = 0
    @State private var hours = 0
    let feelings = ["🙁", "😐", "🙂", "😀","😄"] //another array
    
    var onSave: (Events) -> Void
    
    
    var body: some View {
        NavigationView{
            
            Form { //dont have to put ScrollView
                
                Section (header: Text ("Event Title")) {
                    TextField ("Event name", text: $eventTitle)
                    //Textfield is for user to fill in, $ is to bind (or connect) whatever the user put in the text field to the variable
                }
                
                Section (header: Text ("Date")) {
                    DatePicker ("Start Date", selection : $startDate, in: ...Date(), displayedComponents: .date)
                    //code for date picker :)
                    DatePicker ("End Date", selection : $endDate, in: ...Date(), displayedComponents: .date)
                }
                
                Section (header: Text("Duration")) {
                    Picker("Service hours", selection: $hours) {
                        ForEach(1 ..< 30) {
                            Text("\($0)")
                        }
                    }
                    //.pickerStyle(.navigationLink)
                }
                
                Section (header: Text ("Location")) {
                    TextField ("Location", text: $location)
                }
                
                Section (header: Text ("Organisation")) {
                    TextField ("Organisation", text: $organisation)
                }
                
                Section (header: Text ("Select Feelings")) {
                    Picker ("Emoji", selection: $feeling){
                        ForEach (feelings.indices, id: \.self) {i in Text (self.feelings [i])
                        }
                    } //for putting the emojis frm the array into a picker
                    .pickerStyle (.segmented)
                    //u can try removing this for the picker to look different!
                }
                
                
                Section (header: Text ("Reflection")) {
                    TextField ("Write a memo", text: $reflection)
                }
                
                Section (header: Text ("Upload image")) {
                    ImagePickerView(selectedImageData: $selectedImageData)
                }
                //button to upload image (check out image picker view)
                
                Section () {
                    Button ("Save") {
                        let newEvent = Events(
                             startDate: startDate,
                             endDate: endDate,
                             selectedImageData: selectedImageData,
                             eventTitle: eventTitle,
                             location: location,
                             organisation: organisation,
                             reflection: reflection,
                             feeling: feeling,
                             hours: hours
                          )
                        onSave(newEvent)
                        dismiss()
                    }
                }
            }
            .navigationTitle("New Experience")
            //for the title of the page, wouldnt recommend to reformat this
        }
    }
}


#Preview {
    CreateEventView{_ in }
}
