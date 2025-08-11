//
//  AdditionalToolbar.swift
//  Condee
//
//  Created by woo0 on 11/7/24.
//

import SwiftUI

struct AdditionalToolbar: View {
	@ObservedObject var viewModel: CreateCustomImageSceneViewModel
	
	var body: some View {
		HStack(spacing: 20) {
			Button(action: {
				viewModel.actionSheetType = .image
				viewModel.didSelectAddPhotoButton()
			}, label: {
				Image(systemName: "photo.on.rectangle.angled")
					.font(.system(size: 20))
			})
			.accessibilityIdentifier("AddPhotoButton")
			.buttonStyle(.capsule)
			Button(action: {
				viewModel.didSelectAddStickerButton()
			}, label: {
				Image(systemName: "face.smiling")
					.font(.system(size: 20))
			})
			.accessibilityIdentifier("AddStickerButton")
			.buttonStyle(.capsule)
			Button(action: {
				viewModel.actionSheetType = .text
				viewModel.didSelectAddTextButton()
			}, label: {
				Image(systemName: "square.and.pencil")
					.font(.system(size: 20))
			})
			.accessibilityIdentifier("AddTextButton")
			.buttonStyle(.capsule)
		}
		.padding(4)
		.background(
			Capsule()
				.fill(Color.blue.opacity(0.4))
		)
	}
}
