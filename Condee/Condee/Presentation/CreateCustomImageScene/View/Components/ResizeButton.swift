//
//  ResizeButton.swift
//  Condee
//
//  Created by woo0 on 1/2/25.
//

import SwiftUI

struct ResizeButton: View {
	@Binding var size: CGFloat
	
	let minSize: CGFloat
	let maxSize: CGFloat
	
	var body: some View {
		HStack(spacing: 4) {
			Button(action: {
				if size - 1 >= minSize {
					size -= 1
				}
			}, label: {
				Image(systemName: "minus")
					.font(.system(size: 20))
			})
			.accessibilityIdentifier("IncreaseFontSizeButton")
			.buttonStyle(.capsule)
			Button(action: {
				if size + 1 <= maxSize {
					size += 1
				}
			}, label: {
				Image(systemName: "plus")
					.font(.system(size: 20))
			})
			.accessibilityIdentifier("DecreaseFontSizeButton")
			.buttonStyle(.capsule)
		}
		.padding(4)
		.background(
			Capsule()
				.fill(Color.blue.opacity(0.4))
		)
	}
}
