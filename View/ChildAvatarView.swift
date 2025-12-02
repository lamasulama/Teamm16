//
//  ChildAvatarView.swift
//  team16
//
//  Created by lama bin slmah on 02/12/2025.
//


import SwiftUI

struct ChildAvatarView: View {
    let gender: ChildGender

    var body: some View {
        ZStack {
            // Green circular background
            Circle()
                .fill(Color(red: 0.75, green: 0.93, blue: 0.75)) // soft light green
                .frame(width: 260, height: 260)

            // Avatar image
            Image(gender.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 220)
        }
    }
}
