//
//  MapTest.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI
import MapKit

struct MapTest: View {
    var coordinate: CLLocationCoordinate2D
    
    var body: some View {
        if #available(iOS 17.0, *) {
            Map(position: .constant(.region(region)))
        } else {
            // Fallback on earlier versions
        } // takes a camera position that you initialize with the region.
    }
    
    private var region: MKCoordinateRegion {
        MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
        )
    }
}

#Preview {
    MapTest(coordinate: CLLocationCoordinate2D(latitude: 34.011_286, longitude: -116.166_868))
}
