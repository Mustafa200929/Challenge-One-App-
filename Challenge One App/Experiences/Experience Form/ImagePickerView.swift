//
//  ImagePickerView.swift
//  Challenge One App
//
//  Created by Meagan Sim on 17/5/25.
//

import SwiftUI
import PhotosUI


struct ImagePickerView: View {
    
    @State private var selectedImage: [PhotosPickerItem] = []
    @Binding var selectedImageData: [Data]? //i kinda forgot what these were but they hv square brackets to form an array so u can > 1 pic
    //@Binding connects the variable frm the other page to this page, so u can use the same variable
    //? means it is OPTIONAL to upload the data in an array since u can upload either 1 or more photos SO if u were to remove this it wld be COMPULSORY to add more than 1 image
    
    var body: some View {
        
        PhotosPicker(selection: $selectedImage, maxSelectionCount:6, matching: .images, label: {
            if let selectedImageData,!selectedImageData.isEmpty {
                GeometryReader{ proxy in
                    //GeometryReader measures the size and position of the views it contains relative to its parent, allows u to dynamically adjust your layout based on the available space and the proxy thing just comes with it (i think)
                    
                    //VStacks and HStacks for the bento photo layout thing thats very iOS formatted
                    VStack  {
                        HStack (alignment: .top){
                            if selectedImageData.count > 0 {
                                Image(uiImage: UIImage(data: selectedImageData[0]) ?? UIImage()) //so basically the 1st pic u select is numbered 0 in the array
                                    .resizable()
                                    .frame(width: proxy.size.width * 2/3, height: proxy.size.width * 2/3) //proportion of the image size
                                    .aspectRatio(contentMode: .fit) //scaledToFit()
                            } else {
                                Spacer()
                            }
                            VStack (spacing: 10) {
                                if selectedImageData.count > 1 {
                                    Image(uiImage: UIImage(data: selectedImageData[1]) ?? UIImage())
                                        .resizable()
                                        .frame(width: proxy.size.width / 3 - 5, height: proxy.size.width / 3 - 5)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer() //so if there is no image uploaded it will just leave a space there and the formatting wont be wonky
                                }
                                if selectedImageData.count > 2 {
                                    Image(uiImage: UIImage(data: selectedImageData[2]) ?? UIImage())
                                        .resizable()
                                        .frame(width: proxy.size.width / 3 - 5 , height: proxy.size.width / 3 - 5)
                                        .aspectRatio(contentMode: .fit)
                                } else{
                                    Spacer()
                                }
                            }
                        }
                        HStack {
                            if selectedImageData.count > 3 {
                                Image(uiImage: UIImage(data: selectedImageData[3]) ?? UIImage())
                                    .resizable()
                                    .frame(width: proxy.size.width / 3 - 5, height: proxy.size.width / 3 - 5)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                            if selectedImageData.count > 4 {
                                Image(uiImage: UIImage(data: selectedImageData[4]) ?? UIImage())
                                    .resizable()
                                    .frame(width: proxy.size.width / 3 - 5, height: proxy.size.width / 3 - 5)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                            if selectedImageData.count > 5 {
                                Image(uiImage: UIImage(data: selectedImageData[5]) ?? UIImage())
                                    .resizable()
                                    .frame(width: proxy.size.width / 3 - 5, height: proxy.size.width / 3 - 5)
                                    .aspectRatio(contentMode: .fit)
                            } else{
                                Spacer()
                            }
                        }
                    }
                }
                .aspectRatio(1, contentMode: .fit) //this is to fit in the list view thing in CreateEventView
            } else {
                Text("Upload Image")
                //if like zero images are uploaded the button will just remain as upload image
            }
        })
        .onChange(of: selectedImage){ _,newItem in //.onChange started off with a closure (we'll teach that eventually) that receives one parameter, newValue Now they want you to use the version with a closure that receives 0 (not suitable in this case) or 2 (we call the first parameter _ so we can ignore it)
            
            selectedImageData = [] //resets the array every time you tap on a new image, so the images dont duplicate
            Task {
                for image in newItem {
                    if let data = try? await image.loadTransferable(type: Data.self) {
                            selectedImageData?.append(data)
                            
                        } //im literally not questioning this ^^i have no idea what this does
                    }
                
            }
        }
    }
}
