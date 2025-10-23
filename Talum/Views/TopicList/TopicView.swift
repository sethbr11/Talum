//
//  TopicView.swift
//  Talum
//
//  Created by Seth Brock on 10/21/25.
//

/// AI USAGE: Just the button styling.

import SwiftUI

struct TopicView: View {
    // - MARK: Properties
    let name: String
    let englishName: String
    let description: String
    
    // - MARK: View
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
            RoundedRectangle(cornerRadius: 12)
                .stroke(.secondary, lineWidth: 1)
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(englishName)
                        .foregroundStyle(.primary)
                    Text(description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(3)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "arrow.right")
                    .font(.title)
                    .foregroundColor(.blue)
                    .padding()
            }
        }
        .frame(height: 120)
        .foregroundStyle(.black)
    }
}

#Preview {
    TopicView(name: "Að Kynna Sig", englishName: "Basic Greetings", description: "Learn how to say hello, goodbye, and introduce yourself in Icelandic.")
}
