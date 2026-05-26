//
//  WheelBodyViewModel.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/7.
//

import SwiftUI

class WheelBodyViewModel: ObservableObject {
    
    @Published var degree: Double = Double.random(in: 0..<360)
    @Published var selectedPrize: String? = nil   // 🎯 中獎結果
    @Published var showAlert: Bool = false        // 🪄 顯示 Alert 狀態
    
    let wheelModel: WheelModel
    
    init(wheelModel: WheelModel = .wheelModel) {
        self.wheelModel = wheelModel
    }
    
    func spinToTargetNumber(_ targetNumber: Int) {
        let count = wheelModel.prizes.count
        guard targetNumber >= 1, targetNumber <= count else { return }
        let idx = targetNumber - 1
        let anglePer = 2 * CGFloat.pi / CGFloat(count)
        let baseOffset = CGFloat(wheelModel.spinnerStartAngleOffset) * .pi / 180.0
        let targetPrizeName = resolvePrizeName(for: targetNumber)

        // sector 在 spinner 圖片座標系 (0 = 右方)
        let startAngle = baseOffset + CGFloat(idx) * anglePer
        let endAngle = startAngle + anglePer

        print("🎯 目標數字: \(targetNumber) (index: \(idx))")
        print("📐 扇形範圍 (radians) start=\(startAngle), end=\(endAngle)")

        // 計算要轉多少（弧度）
        let deltaRadians = calculateRotationToTarget(startAngle: startAngle, endAngle: endAngle)
        // 計算要轉多少（角度）
        let deltaDegrees = Double(deltaRadians) * 180.0 / .pi
        print("🔄 delta (radians): \(deltaRadians), delta (degrees): \(deltaDegrees)")

        // 用累加方式（從現狀接續轉動）
        withAnimation(.easeInOut(duration: 5)) {
            degree += deltaDegrees
        }
        
        // 🎬 在動畫結束後觸發 Alert
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.selectedPrize = targetPrizeName
            self.showAlert = true
        }
    }
    
    // 計算隨機旋轉角度（回傳弧度）
    private func calculateRotationToTarget(startAngle: CGFloat, endAngle: CGFloat) -> CGFloat {
        let sectorRange = endAngle - startAngle
        let safeRange = sectorRange * 0.9 // 避開邊緣
        let safeStart = startAngle + sectorRange * 0.1 //計算安全起始點: 把起始點向內推進 10%
        let randomOffset = CGFloat.random(in: 0...safeRange)
        let randomTargetAngle = safeStart + randomOffset // 這是 wheel 座標系中的目標角度 (radians)

        let fullCircle = 2 * CGFloat.pi
        let pointerAngle = -CGFloat.pi / 2 // 指針固定在頂部

        // currentWheelRotation 用弧度表示 (角度 -> 弧度)
        let currentWheelRotation = CGFloat(self.degree) * .pi / 180.0
        
        let deltaRaw = pointerAngle - currentWheelRotation - randomTargetAngle
        let desiredBase = normalizeAngle(deltaRaw) // 0..2π 的基礎值

        // 多圈效果
        let extraRounds = CGFloat(Int.random(in: 5...8)) * fullCircle
        var delta = desiredBase + extraRounds

        // 保證為正數（通常 already positive，但保險）
        if delta < 0 {
            let steps = ceil(abs(delta) / fullCircle)
            delta += steps * fullCircle
        }

        // debug 輸出
        print("🎲 randomTargetAngle(radians): \(randomTargetAngle)")
        print("⚙️ currentWheelRotation(radians): \(currentWheelRotation)")
        print("⚙️ deltaRaw: \(deltaRaw), desiredBase: \(desiredBase), extraRounds: \(extraRounds)")
        print("✅ 最終 delta (radians): \(delta)")

        return delta
    }

    // 標準化角度到 0..2π
   private func normalizeAngle(_ angle: CGFloat) -> CGFloat {
        let full = 2 * CGFloat.pi
        var result = angle.truncatingRemainder(dividingBy: full)
        if result < 0 { result += full }
        return result
    }

    private func resolvePrizeName(for spinnerNumber: Int) -> String {
        if let mappedPrize = wheelModel.prizes.first(where: { wheelModel.prizeToSpinnerNumber[$0] == spinnerNumber }) {
            return mappedPrize
        }
        return "\(spinnerNumber)獎"
    }
}
