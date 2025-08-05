//
//  CompatibilityBar.swift
//  challenge1 app
//
//  Created by Phoebe Sim on 17/5/25.
//

//
//  BarsView.swift
//  challenge1
//
//  Created by Mustafa Topiwala on 1/6/25.
//

import SwiftUI

struct CompatibilityBar: View {
    var progress: Float
    var color: Color = Color.green
    var icon: String
    var category: String
    
    var body: some View {
        VStack (spacing: 4) {
            ZStack {
                Circle()
                    .stroke(lineWidth: 15.0)
                    .opacity(0.20)
                    .foregroundColor(Color.gray)
                Circle()
                    .trim(from: 0.0, to: CGFloat(min(self.progress, 1.0)))
                    .stroke(style: StrokeStyle(lineWidth: 9.0, lineCap: .round, lineJoin: .round))
                    .foregroundColor(color)
                    .rotationEffect(Angle(degrees:270))
                   // .animation(.easeInOut(duration:0.5))
                Image(systemName: icon )
                    .resizable()
                    .frame(width: 55, height: 45)
                
            }
            .frame(width: 100.0, height: 100.0)
            .padding(20.0).onAppear()
            Text (category)
                .font(.subheadline)
        }
    }
}
#Preview {
    CompatibilityBar(progress: 0.3, icon: "heart", category: "sigma")
}

struct CommunitySupportBar: View {
    var communitySupportProgress: Float
    
    var body: some View {
        CompatibilityBar(progress: communitySupportProgress, color: Color.blue, icon:  "figure.2.and.child.holdinghands", category: "Community Support")
        
        }
    }
#Preview {
    CommunitySupportBar(communitySupportProgress:0.5)
}


struct EducationAndTechnologyBar: View {
    var educationAndTechnologyProgress: Float
    
    var body: some View {
        CompatibilityBar(progress: educationAndTechnologyProgress, color: Color.purple, icon: "graduationcap.fill", category: "Education & Technology")
        
        }
    }
#Preview {
    EducationAndTechnologyBar(educationAndTechnologyProgress:0.5)
}

struct EnvironmentAndAnimalsBar: View {
    var environmentAndAnimalsProgress: Float
    
    var body: some View {
        CompatibilityBar(progress: environmentAndAnimalsProgress, color: Color.green, icon: "tree.fill", category: "Environment & Animals")
        
        }
    }
#Preview {
    EnvironmentAndAnimalsBar(environmentAndAnimalsProgress:0.5)
}

struct HealthAndWellbeingBar: View {
    var healthAndWellbeingProgress: Float
    
    var body: some View {
        CompatibilityBar(progress: healthAndWellbeingProgress, color: Color.red, icon: "stethoscope", category:"Health & Well-being")
        
        }
    }
#Preview {
    HealthAndWellbeingBar(healthAndWellbeingProgress:0.5)
}
