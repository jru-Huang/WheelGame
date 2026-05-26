//
//  NoticeViewModel.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/8.
//

import SwiftUI

class NoticeViewModel: ObservableObject {
    @Published var noticeTitle: String
    @Published var noticeContent: String
    
    init(model: WheelModel) {
        self.noticeTitle = model.noticeTitle
        self.noticeContent = model.noticeContent
    }
}
