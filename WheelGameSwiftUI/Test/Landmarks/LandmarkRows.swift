//
//  LandmarkRows.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI

struct LandmarkRows: View {
    var landmark: Landmark
    
    var body: some View {
        HStack{
            
            landmark.image
                .resizable()
                .frame(width: 50, height: 50)
            Text(landmark.name)
            
            Spacer(minLength: 20)
            
            if landmark.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
            }
        }
    }
}

//#Preview("Group") {
//    LandmarkRows(landmark: landmarks[0])
//}
//
//#Preview("Domestic") {
//    LandmarkRows(landmark: landmarks[1])
//}

#Preview {
    let landmarks = ModelData().landmarks
    Group {
        LandmarkRows(landmark: landmarks[0])
        LandmarkRows(landmark: landmarks[1])
    }
}
