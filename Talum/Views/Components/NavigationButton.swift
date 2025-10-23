//
//  NavigationButton.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

/// AI USAGE: Help with enum and action property

import SwiftUI

enum NavDirection {
    case previous
    case next
}

struct NavigationButton: View {
    // - MARK: Properties
    let direction: NavDirection
    var isDisabled: Bool = false
    let action: () -> Void
    
    // - MARK: Computed Properties
    private var iconName: String {
        switch direction {
        case .previous:
            return "arrow.left.circle.fill"
        case .next:
            return "arrow.right.circle.fill"
        }
    }
    
    // - MARK: View
    var body: some View {
        Button(action: action) {
            Image(systemName: iconName)
                .font(.largeTitle)
        }
        .disabled(isDisabled)
    }
}

#Preview {
    HStack(spacing: 40) {
        NavigationButton(direction: .previous, isDisabled: true) {
            print("Tapped Previous (disabled)")
        }
        NavigationButton(direction: .next) {
            print("Tapped Next (enabled)")
        }
    }
}
