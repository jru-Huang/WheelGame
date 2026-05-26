//
//  ContentView.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/9/26.
//

import SwiftUI

extension Color {
    init(r: Double, g: Double, b: Double) {
        self.init(red: r/255, green: g/255, blue: b/255)
    }
}

struct ContentView: View {
    @StateObject private var wheelVM: WheelBodyViewModel
    
    init() {
        let model = WheelModel.wheelModel
        _wheelVM = StateObject(wrappedValue: WheelBodyViewModel(wheelModel: model))
    }
    
    var body: some View {
        ZStack {
            GeometryReader { geo in
                
                ScrollView(.vertical) {
                    
                    VStack{
                        // 上方 Banner
                        Image("Rectangle 200") // 這裡換成你的圖片
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                        
                        Spacer(minLength: 40)
                        
                        // 轉盤本體
                        WheelBody(viewModel: wheelVM)
                            .frame(width: 300, height: 300)
                        
                        Spacer(minLength: 40)
                        
                        // 下方規則文字
                        NoticeBgView(noticeTitle: wheelVM.wheelModel.noticeTitle, noticeContent: wheelVM.wheelModel.noticeContent)
                        
                    }
                    .frame(maxWidth: .infinity, minHeight: geo.size.height + geo.safeAreaInsets.bottom, alignment: .top)
                    
                }
                .background(Color(r:255,g: 249,b: 227) // 米黃色
                    .ignoresSafeArea())
            }
            if wheelVM.showAlert {
                AlertView(isPresented: $wheelVM.showAlert, prizeItem: wheelVM.wheelModel.prizeItem)
            }
        }
    }
}

#Preview {
    ContentView()
}
