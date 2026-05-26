//
//  WheelModel.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/9.
//

import SwiftUI

struct WheelModel {
    
    let prizes: [String]
    let colorA: Color
    let colorB: Color
    let pointerColor: Color
    let spinTargetNumber: Int
    let prizeToSpinnerNumber: [String: Int]
    let spinnerStartAngleOffset: Double
    let noticeTitle: String
    let noticeContent: String
    let prizeItem: String
    
    static let wheelModel = WheelModel (
        prizes: ["金獎","銅獎","銀獎", "鐵獎", "錫獎", "A獎", "B獎", "C獎", "D獎", "E獎", "F獎", "K獎"],
        colorA: Color(r: 193, g: 169, b: 255), // 紫
        colorB: Color(r: 253, g: 197, b: 0), // 黃
        pointerColor: Color(r: 255, g: 177, b: 73), //橘
        spinTargetNumber: 1, // 每次點擊會鎖定 Spinner 圖上的第幾格（1-based）
        prizeToSpinnerNumber: [
            "金獎": 1,
            "銅獎": 2,
            "銀獎": 3,
            "鐵獎": 4,
            "錫獎": 5,
            "A獎": 6,
            "B獎": 7,
            "C獎": 8,
            "D獎": 9,
            "E獎": 10,
            "F獎": 11,
            "K獎": 12
        ], // 獎項名稱對應 Spinner 圖上的數字（1-based）
        spinnerStartAngleOffset: 0, // Spinner 圖片中 index 0 扇形起始角度偏移（度）
        noticeTitle: "活動規則及注意事項",
        noticeContent: "優惠代碼注意事項 遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。\n遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。\n遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。",
        prizeItem: "大阪環球影城\n買一送一\n文案最多八字三行"
        
    )
}
