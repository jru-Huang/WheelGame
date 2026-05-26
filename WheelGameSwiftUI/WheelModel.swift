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
    let spinnerStartAngleOffset: Double
    let noticeTitle: String
    let noticeContent: String
    let prizeItem: String
    
    static let wheelModel = WheelModel (
        prizes: ["1獎","2獎","3獎","4獎","5獎","6獎"],
        colorA: Color(r: 193, g: 169, b: 255), // 紫
        colorB: Color(r: 253, g: 197, b: 0), // 黃
        pointerColor: Color(r: 255, g: 177, b: 73), //橘
        spinTargetNumber: 4, // 每次點擊會鎖定 Spinner 圖上的第幾格（1-based）
        spinnerStartAngleOffset: (-CGFloat.pi / 2), // 弧度( -90°)
        noticeTitle: "活動規則及注意事項",
        noticeContent: "優惠代碼注意事項 遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。\n遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。\n遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。遊戲的相關事項，文字文字文字。",
        prizeItem: "大阪環球影城\n買一送一\n文案最多八字三行"
        
    )
}
