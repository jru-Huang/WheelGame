//
//  WheelGameSwiftUIApp.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/9/26.
//

import SwiftUI

@main
struct WheelGameSwiftUIApp: App {
    @State private var modelData = ModelData()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
//            LandmarkRows(landmark: landmarks[0])
            
//            ContentView2()
//                .environmentObject(modelData)
//                .environment(modelData) //新版寫法
        }
    }
}
