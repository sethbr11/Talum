//
//  ProgressBar.swift
//  Talum
//
//  Created by Seth Brock on 10/22/25.
//

/// AI USAGE: Just for inspiration.

import SwiftUI

struct ProgressBar: View {
    // - MARK: Properties
    let text: String
    let progress: Int
    let total: Int
    var onTop: Bool = false
    
    // - MARK: View
    var body: some View {
        VStack {
            if onTop {
                Text(text)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            ProgressView(value: Double(progress), total: Double(total))
                .animation(.easeInOut, value: progress)
            if !onTop {
                Text(text)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    ProgressBar(
        text: "Page 3 of 5",
        progress: 3,
        total: 5
    )
}
