//
//  NewMovieFormView.swift
//  Watchlist
//
//  Created by Luiz Eduardo on 06/06/26.
//

import SwiftData
import SwiftUI

struct NewMovieFormView: View {
	// MARK: - PROPERTIES
	@Environment(\.modelContext) var modelContext
	@Environment(\.dismiss) var dismiss
	@State private var title: String = ""
	@State private var selectGenre: Genre = .kids

	private func addNewMovie() {
		let newMovie = Movie(title: title, genre: selectGenre)
		modelContext.insert(newMovie)
		title = ""
		selectGenre = .kids
	}

	var body: some View {
		Form {
			List {
				// MARK: - HEADER
				Text("What to Watch")
					.font(.largeTitle.weight(.black))
					.foregroundStyle(.blue.gradient)
					.frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
					.padding(.vertical)

				// MARK: - TITLE
				TextField("Movie Title", text: $title)
					.textFieldStyle(.roundedBorder)
					.font(.largeTitle.weight(.light))

				// MARK: - GENRE
				Picker("Genre", selection: $selectGenre) {
					ForEach(Genre.allCases) { genre in
						Text(genre.name)
							.tag(genre)
					}
				}

				// MARK: - SAVE BUTTON
				Button {
					if title.isEmpty
						|| title.trimmingCharacters(in: .whitespacesAndNewlines)
							.isEmpty
					{
						return
					} else {
						addNewMovie()
						dismiss()
					}
				} label: {
					Text("Save")
						.font(.title2.weight(.medium))
						.frame(maxWidth: .infinity)
				}
				.buttonStyle(.borderedProminent)
				.controlSize(.extraLarge)
				.buttonBorderShape(.roundedRectangle)
				.disabled(
					title.isEmpty
						|| title.trimmingCharacters(in: .whitespacesAndNewlines)
							.isEmpty
				)

				// MARK: - CANCEL BUTTON
				Button {
					dismiss()
				} label: {
					Text("Close")
						.frame(maxWidth: .infinity)
				}

			}  //: LIST
			.listRowSeparator(.hidden)
		}  //: FORM
	}
}

#Preview {
	NewMovieFormView()
}
