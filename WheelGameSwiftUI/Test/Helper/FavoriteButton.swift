//
//  FavoriteButton.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/3.
//

import SwiftUI

struct FavoriteButton: View {
    @Binding var isSet: Bool
    //The binding property wrapper enables you to read and write between a property that stores data and a view that displays and changes the data. Because you use a binding, changes made inside this view propagate back to the data source.
    var body: some View {
        Button {
//            isSet.toggle()
            isSet = !isSet
        } label: {
            //The title string that you provide for the button’s label doesn’t appear in the UI when you use the iconOnly label style, but VoiceOver uses it to improve accessibility.
            
            Label("Toggle Favorite", systemImage: isSet ? "star.fill" : "star")
                .labelStyle(.iconOnly)
                .foregroundStyle(isSet ? .yellow : .gray)
        }
    }
}

#Preview {
    FavoriteButton(isSet: .constant(true))
}
