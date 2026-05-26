//
//  AlertView.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/17.
//

import SwiftUI

struct AlertView: View {
    @Binding var isPresented: Bool
    @State private var scale: CGFloat = 0.8
    @State private var opacity: Double = 0
    
    var prizeItem: String
    
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Color.black
                    .opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        dismissView()
                    }
                
                VStack {
                    Image("discount_received")
                        .padding(.bottom, 16)
                    
                    VStack(alignment: .center,spacing: 8) {
                        Text("恭喜獲得")
                            .font(Font.custom("PingFang TC", size: 18).weight(.semibold))
                            .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                        Text(prizeItem)
                            .font( Font.custom("PingFang TC", size: 16).weight(.semibold))
                            .multilineTextAlignment(.center)
                            .foregroundColor(Color(red: 0.43, green: 0.43, blue: 0.43))
                        
                    }.padding(.bottom, 40)
                    
                    Button {
                        print("前往查看")
                        dismissView()
                    } label: {
                        Text("前往查看")
                    }
                    .padding(.horizontal, 40)
                    .padding(.vertical, 10)
                    .foregroundStyle(Color.white)
                    .background(
                        LinearGradient(
                            gradient: Gradient.init(colors: [Color(red: 0.38, green: 0.21, blue: 1), Color(red: 0.6, green: 0.34, blue: 0.83)]),
                            startPoint: UnitPoint(x: 0.5, y: 1.5),
                            endPoint: UnitPoint(x: 0.45, y: 0))
                    )
                    .cornerRadius(20)
                }
                .padding(.horizontal, 68)
                .padding(.vertical, 16)
                .background(Color.white)
                .cornerRadius(12)
                
                .scaleEffect(scale)
                .opacity(opacity)
                .onAppear {
                    // 彈出動畫：先淡入再放大
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.825).delay(0.1)) {
                        opacity = 1
                        scale = 1
                    }
                }
            }
        }
    }
    //.spring(response: 0.5, dampingFraction: 0.825)
    private func dismissView() {
        withAnimation(.easeInOut(duration: 0.25)) {
            opacity = 0
            scale = 0.8
        }
        // 延遲一點再關閉視圖
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            isPresented = false
        }
    }
}

#Preview {
    AlertView(isPresented: .constant(true), prizeItem: "hahaha")
}
