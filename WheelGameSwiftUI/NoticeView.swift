//
//  NoticeView.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI

struct NoticeBgView: View {
//    @ObservedObject var viewModel: NoticeViewModel
    var noticeTitle: String
    var noticeContent: String
    
    var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                Text(noticeTitle)
                    .font(.system(size: 16, weight: .bold))
                    .fontWeight(.heavy)
                    .foregroundColor(.gray)
                Text(noticeContent)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            .padding(EdgeInsets(top: 16, leading: 16, bottom: 40, trailing: 16))
            .frame(maxWidth: .infinity, alignment: .leading) // 撐滿 ScrollView 寬度
            .background(Color(r: 255, g: 236, b: 169))
    }
}

#Preview {
    ContentView()
}
