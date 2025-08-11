//
//  CapsuleButtonStyle.swift
//  Condee
//
//  Created by woo0 on 8/10/25.
//

import SwiftUI

struct CapsuleButtonStyle: ButtonStyle {
	func makeBody(configuration: Configuration) -> some View {
		configuration.label
			.frame(width: 40, height: 40)
			.background(configuration.isPressed ? Color.accentColor.opacity(0.6) : Color.accentColor)
			.foregroundColor(.white)
			.clipShape(Circle())
			.controlSize(.large)
			.scaleEffect(configuration.isPressed ? 0.95 : 1.0)
	}
}

extension ButtonStyle where Self == CapsuleButtonStyle {
	static var capsule: CapsuleButtonStyle { CapsuleButtonStyle() }
}
