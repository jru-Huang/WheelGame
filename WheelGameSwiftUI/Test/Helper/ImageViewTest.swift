//
//  ImageViewTest.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI

struct ImageViewTest: View {
    var image: Image
    
    var body: some View {
        image
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.white, lineWidth: 4)
            }
            .shadow(radius: 4)
    }
}

#Preview {
    ImageViewTest(image: Image("Rectangle 200"))
}
