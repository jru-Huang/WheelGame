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
        ZStack {
            Image("Spinner")
                .resizable()
                .scaledToFit()
                .rotationEffect(.degrees(viewModel.degree))

            SpinButtonView(color: viewModel.wheelModel.pointerColor) {
                viewModel.spinToTargetNumber(viewModel.wheelModel.spinTargetNumber)
            }
        }
    }
}

struct SpinButtonView: View {
    let color: Color
    var spinAction: () -> Void

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            let circleSize = size * 0.25
            let triangleWidth = size * 0.06
            let triangleHeight = size * 0.27
            let triangleOffset = -size * 0.22
            let textSize = circleSize * 0.3

            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: circleSize, height: circleSize)

                TrianglePointer()
                    .fill(color)
                    .frame(width: triangleWidth, height: triangleHeight)
                    .offset(y: triangleOffset)

                Text("GO")
                    .foregroundColor(.white)
                    .font(.system(size: textSize, weight: .bold))
            }
            .compositingGroup()
            .shadow(radius: 8)
            .frame(width: geo.size.width, height: geo.size.height)
            .onTapGesture(perform: spinAction)
        }
    }
}

struct TrianglePointer: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w / 2, y: 0))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.addLine(to: CGPoint(x: w, y: h))
        path.closeSubpath()
        return path
    }
}

#Preview {
    let viewModel = WheelBodyViewModel()
    WheelBody(viewModel: viewModel)
}
