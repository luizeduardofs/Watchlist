//
//  ButtonImageView.swift
//  Watchlist
//
//  Created by Luiz Eduardo on 06/06/26.
//

import SwiftUI

struct ButtonImageView: View {
	let symbolName: String
	
    var body: some View {
        Image(systemName: symbolName)
			 .resizable()
			 .scaledToFit()
			 .foregroundStyle(.blue.gradient)
			 .padding(8)
			 .background(
				Circle()
					.fill(.ultraThickMaterial)
			 )
			 .frame(width: 80)
    }
}

#Preview {
	ButtonImageView(symbolName: "plus.circle.fill")
}
