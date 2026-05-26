//
//  LandmarkList.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/2.
//

import SwiftUI

struct LandmarkList: View {
    @EnvironmentObject var modelData: ModelData // <<--- 舊寫法，確保 ModelData 是 ObservableObject
//    @Environment(ModelData.self) var modelData //The @Environment property wrapper enables you to read the model data of the current view. Adding an environment(_:) modifier passes the data object down through the environment.
    @State private var showFavoritesOnly = false
    
    var filteredLandmarks: [Landmark] {
        modelData.landmarks.filter { landmark in
//            if showFavoritesOnly == false {
//                return true // 返回 true 則保留，返回 false 則丟棄
//            }else{
//                return landmark.isFavorite
//            }
            (!showFavoritesOnly || landmark.isFavorite)
        }
    }
    
    var body: some View {
//        List {
//            LandmarkRows(landmark: landmarks[0])
//            LandmarkRows(landmark: landmarks[1])
//        }
        
        // no conformance Identifiable protocol
//        List(landmarks, id: \.id) {
//            landmark in
//            LandmarkRows(landmark: landmark)
//        }
        
        // conformance Identifiable protocol
//       List(landmarks) { landmark in
//           LandmarkRows(landmark: landmark)
//       }
        
        //on iPad navigation split view
        if #available(iOS 16.0, *) {
            NavigationSplitView {
                
                List {
                    Toggle(isOn: $showFavoritesOnly) {
                        Text("Favorites only")
                    }
                    
                    //                ForEach(filteredLandmarks) { landmark in
                    //                    NavigationLink {
                    //                        LandmarkDetail(landmark: landmark)
                    //                    } label: {
                    //                        LandmarkRows(landmark: landmark)
                    //                    }
                    //                }
                    ForEach(filteredLandmarks) { landmark in
                        
                        // *** 關鍵修改：獲取 index 和 binding ***
                        // 1. 找到該地標在 ModelData 陣列中的索引
                        if let index = modelData.landmarks.firstIndex(where: { $0.id == landmark.id }) {
                            
                            NavigationLink {
                                // 2. 在呼叫 LandmarkDetail 時傳遞綁定
                                LandmarkDetail(
                                    landmark: landmark,
                                    isFavorite: $modelData.landmarks[index].isFavorite // <<--- 傳遞綁定
                                )
                            } label: {
                                LandmarkRows(landmark: landmark)
                            }
                        } else {
                            // 處理找不到 index 的情況 (不應該發生)
                            LandmarkRows(landmark: landmark)
                        }
                    }
                }
                .animation(.default, value: filteredLandmarks)
                .navigationTitle("Colat Tour")
                
            } detail: {
                Text("Select a Landmark")
            }
        } else {
            // Fallback on earlier versions
        }
         
    }
}

#Preview {
    LandmarkList()
        .environmentObject(ModelData())
//        .environment(ModelData())
}
