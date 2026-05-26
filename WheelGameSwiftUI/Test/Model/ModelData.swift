//
//  ModelData.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import Foundation
//@Observable //any observable property changes that could affect a view, and displays the correct version of the view after a change.
class ModelData: ObservableObject {
//    var landmarks: [Landmark] = load("landmarksData.json")
    // 對於會影響 UI 的可變屬性，必須使用 @Published
        @Published var landmarks: [Landmark] = load("landmarksData.json") 
}

func load<T: Decodable>(_ filename: String) -> T {
    let data: Data
    
    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Could not find \(filename) in bundle")
    }
    
    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Could not load \(filename) from main bundle:\n\(error)")
    }
    
    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        // 印出實際的 JSON 內容來除錯
        if let jsonString = String(data: data, encoding: .utf8) {
            print("JSON Content:\n\(jsonString)")
        }
        
        // 印出詳細錯誤訊息
        if let decodingError = error as? DecodingError {
            switch decodingError {
            case .dataCorrupted(let context):
                print("Data corrupted: \(context)")
            case .keyNotFound(let key, let context):
                print("Key '\(key)' not found: \(context.debugDescription)")
            case .typeMismatch(let type, let context):
                print("Type '\(type)' mismatch: \(context.debugDescription)")
            case .valueNotFound(let type, let context):
                print("Value '\(type)' not found: \(context.debugDescription)")
            @unknown default:
                print("Unknown decoding error: \(error)")
            }
        }
        
        fatalError("Could not parse \(filename) as \(T.self):\n\(error)")
    }
}
