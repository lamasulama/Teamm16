//
//  ChildGender.swift
//  team16
//
//  Created by lama bin slmah on 02/12/2025.
//


import Foundation

enum ChildGender: String, CaseIterable, Identifiable {
    case boy
    case girl

    var id: String { rawValue }

    /// Asset name for the avatar image in Assets.xcassets
    var imageName: String {
        switch self {
        case .boy:  return "boyAvatar"   // change to your real asset name
        case .girl: return "girlAvatar"  // change to your real asset name
        }
    }
}
