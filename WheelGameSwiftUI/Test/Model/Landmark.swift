//
//  Landmark.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import Foundation
import SwiftUI
import CoreLocation

struct Landmark: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var park: String
    var state: String
    var description: String
    var isFavorite: Bool
    
    var image: Image {
        switch id {
        case 1: return Image("cola_group")
        case 2: return Image("cola_domestic")
        case 3: return Image("cola_mp")
        case 4: return Image("cola_hotel")
        case 5: return Image("cola_ticket")
        default: return Image(systemName: "questionmark.circle")
        }
    }
    
//    private var imageName: String
//    var image: Image {
//        Image(imageName)
//        
//    }
    
    private var coordinates: Coordinates
    var locationCoordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: coordinates.latitude,
            longitude: coordinates.longitude
        )
    }
    
    struct Coordinates: Hashable, Codable {
        var latitude: Double
        var longitude: Double
    }
}
