//
//  LandmarkDetail.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI

struct LandmarkDetail: View {
//    @Environment(ModelData.self) var modelData
    var landmark: Landmark
    
    // 舊寫法：必須在 View 頂部定義一個 @Binding 屬性
    @Binding var isFavorite: Bool // 需要手動宣告綁定
    
//    var landmarkIndex: Int {
//        modelData.landmarks.firstIndex(where: { $0.id == landmark.id})!
//    }
    
    var body: some View {
//        @Bindable var modelData = modelData
        
        ScrollView {
            VStack {
                MapTest(coordinate: landmark.locationCoordinate)
                    .frame(height: 300)
                
                ImageViewTest(image: landmark.image)
                    .offset(y: -20)
                    .padding(.bottom, -20)
                
                VStack(alignment: .leading) {
                    HStack {
                        Text(landmark.name)
                            .font(.headline)
                        FavoriteButton(isSet: $isFavorite)
//                        FavoriteButton(isSet: $modelData.landmarks[landmarkIndex].isFavorite)
                        //雙向綁定，將按鈕的狀態直接連結到模型數據中地標的 isFavorite 屬性。
                    }
                    
                    HStack {
                        Text(landmark.park)
                        Spacer()
                        Text(landmark.state)
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    
                    Divider()
                    
                    Text("About \(landmark.name)")
                    Text(landmark.description)
                }
                .padding()
                
                Spacer()
            }
        }
        .navigationTitle(landmark.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// 移除原有的 #Preview {...} 區塊
// 使用標準的 PreviewProvider 結構來定義狀態
struct LandmarkDetail_Previews: PreviewProvider {
    
    // 1. 將 @State 提升為靜態屬性。這是在預覽中定義狀態的官方方式。
    // 注意：您不需要使用 @State，因為 Xcode 15+ 支援在 PreviewProvider 頂層使用 @State。
    // 但是為了相容性，通常使用 @StateObject 或直接使用 let/var 創建 ModelData 更安全。
    
    // 讓我們直接使用一個可以讓您存取綁定的 helper 結構 (最簡單的方法)
    
    // 這是最簡單、最乾淨，且可交互的預覽寫法：
    @StateObject static var modelData = ModelData()
    
    static var previews: some View {
        // 確保陣列不為空
        let firstLandmark = modelData.landmarks[0]
        
        LandmarkDetail(
            landmark: firstLandmark,
            // 由於 modelData 是 @StateObject/ObservableObject，可以直接使用 $ 符號
            isFavorite: $modelData.landmarks[0].isFavorite
        )
        // 注入環境物件
        .environmentObject(modelData)
    }
}
/*
#Preview {
    // 1. 創建 ModelData 實例
//    @Previewable
    @Previewable @State var modelData = ModelData()
    // 2. 找到第一個地標，並使用其綁定
    // 注意：您需要確保 modelData.landmarks 陣列是可變的 (@Published)
    // 關鍵：從 ModelData 實例中獲取第一個地標的 isFavorite 屬性的綁定
    LandmarkDetail(landmark: modelData.landmarks[0],
                   isFavorite: $modelData.landmarks[0].isFavorite)
        .environmentObject(modelData) // 確保整個 View 結構都能存取 modelData
//        .environment(modelData)
}
*/
/*
 >> 視圖職責：直接資料傳遞（Source of Truth） <<
 LandmarkDetail 的職責：這個 View 的主要職責是顯示單一地標 (landmark) 的詳細資訊。

 資料來源 (var landmark: Landmark)：當您從 LandmarkList 導航到 LandmarkDetail 時，LandmarkList 已經將完整的 Landmark 結構實例作為參數傳遞給 LandmarkDetail 了。

 結論：由於 View 已經擁有一個完整的、專用的資料包 (landmark)，它直接從這個包中讀取資料（例如 landmark.name、landmark.description）是最直接、最有效率的方式，不需要繞遠路再去模型數據中查詢。
 ----------------------@Bindable----------------
 創建雙向綁定 (Two-Way Binding)： @Bindable 的主要作用是為一個符合 @Observable 的物件建立綁定 (Binding)。它允許您對該物件的 var 屬性使用美元符號 ($) 語法，從而建立雙向資料流。
 
 使用 @Bindable 後，SwiftUI 讓您可以直接在 body 內部為您的環境物件 (modelData) 建立一個臨時代理，從而避免了在 LandmarkDetail View 結構中增加額外的 @Binding 屬性。
 
 >> 僅在需要時啟用綁定
@Bindable 本質上是將 modelData 這個物件包裝起來，讓它可以在 body 內部使用 $ 符號。將其放在 body 內，意味著這個綁定的功能只在 body 渲染時存在，並專門用於傳遞給子視圖。

這讓程式碼更乾淨，將邏輯集中在 View 的繪製和資料流的需要點。
 
 // 舊寫法：必須在 View 頂部定義一個 @Binding 屬性
 @Binding var isFavorite: Bool // 需要手動宣告綁定

 var body: some View {
     FavoriteButton(isSet: $isFavorite) // 然後在 body 裡使用
 }
 //... 接著在父 View 中將 ModelData 的屬性傳入這個 @Binding
 */
