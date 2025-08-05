//
//  IntroView.swift
//  Challenge One App
//
//  Created by Mustafa Topiwala on 3/6/25.
//

//
//  IntroView.swift
//  challenge1
//
//  Created by Mustafa Topiwala on 3/6/25.
//
import SwiftUI

struct IntroView: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    var body: some View {
            NavigationStack{
                    VStack{
                        Text("\"Volunteer. Start where you are. Use what you have. DO what you can\"")
                            .padding()
                            .font(.title)
                        
                        Text("-Arther Ashe")
                            .font(.title)
                            .bold()
                        NavigationLink{
                            QuestionView(index: 0)
                        }label:{
                            Text("Start your volunteering journey here")
                                .padding()
                                .clipShape(Rectangle())
                                .background(Color.pink)
                                .foregroundColor(.white)
                                .cornerRadius(.infinity)
                        }.padding()
                        
                        }
                    }.padding()
                        }

                
    }
    
        
    



#Preview {
    IntroView()
}
