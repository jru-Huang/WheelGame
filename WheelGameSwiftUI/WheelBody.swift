//
//  WheelBody.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/1.
//

import SwiftUI

struct WheelBody: View {
    @ObservedObject var viewModel: WheelBodyViewModel

    var body: some View {
        Image("Spinner_1")
            .resizable()
            .scaledToFill()
            .rotationEffect(.degrees(viewModel.randomStartDegree))
            .overlay {
                SpinButtonView(
                    color: viewModel.wheelModel.pointerColor,
                    spinAction: {
                viewModel.spinToTargetNumber(viewModel.wheelModel.spinTargetNumber)
                })
            }
    }
}

struct SpinButtonView: View {
    let color: Color
    var spinAction: () -> Void

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            let pointSize = size * 0.5
            ZStack {
                Image("point")
                    .resizable()
                    .scaledToFit()
                    .frame(width: pointSize, height: pointSize)
                    // point 圖本身上方有箭頭，稍微往上提一點讓圓心更接近轉盤中心。
                    .offset(y: -pointSize * 0.06)
            }
            .compositingGroup()
            .shadow(radius: 8)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .contentShape(Rectangle())
            .onTapGesture(perform: spinAction)
        }
    }
}

#Preview {
    let viewModel = WheelBodyViewModel()
    WheelBody(viewModel: viewModel)
}
