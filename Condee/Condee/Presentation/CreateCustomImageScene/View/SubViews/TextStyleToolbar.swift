//
//  TextStyleToolbar.swift
//  Condee
//
//  Created by woo0 on 11/26/24.
//

import SwiftUI

struct TextStyleToolbar: View {
	@ObservedObject var viewModel: CreateCustomImageSceneViewModel
	
	@State private var colorPickerSize: CGSize = .zero
	
	@State var fontSize: CGFloat = 17
	@State var selectedColor: Color = .black
	
	var body: some View {
		if let index = viewModel.addedCanvasElements.firstIndex(where: { $0.id == viewModel.currentEditingCanvasElement?.id }), let element = viewModel.addedCanvasElements[safe: index], element.type.isTextElement {
			HStack(spacing: 10) {
				HStack(spacing: 0) {
					Text("\(Int(viewModel.addedCanvasElements[index].fontSize))")
						.accessibilityIdentifier("FontSizeLabel")
						.frame(width: 24)
						.font(.system(size: 17))
						.foregroundStyle(.primary)
					Text("pt")
						.font(.system(size: 17))
						.foregroundStyle(.primary)
				}
				.padding(.leading, 10)
				ResizeButton(size: $fontSize, minSize: 5, maxSize: 99)
				ColorPicker("", selection: $selectedColor)
					.labelsHidden()
					.accessibilityAddTraits(.isButton)
					.accessibilityIdentifier("ColorPickerButton")
					.frame(width: 40, height: 40)
					.padding(.trailing, 10)
			}
			.onAppear {
				fontSize = viewModel.currentEditingCanvasElement?.fontSize ?? 17
			}
			.onChange(of: fontSize, {
				viewModel.updateFontSize(newSize: fontSize, index: index)
			})
			.onChange(of: selectedColor, {
				viewModel.updateTextColor(newColor: selectedColor, index: index)
			})
			.background(
				RoundedRectangle(cornerRadius: 15)
					.fill(Color.gray.opacity(0.15))
			)
			.overlay(
				RoundedRectangle(cornerRadius: 15)
					.stroke(Color.gray.opacity(0.3), lineWidth: 1)
			)
		}
	}
}
