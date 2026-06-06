//
//  ContentView.swift
//  Watchlist
//
//  Created by Luiz Eduardo on 06/06/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
	// MARK: - PROPERTIES
	@Environment(\.modelContext) var modelContext
	@Query private var movies: [Movie]
	@State private var isSheetPresented = false
	@State private var randomMovie = ""
	@State private var isShowingAlert = false
	
	private func randomMovieGenerator() {
		randomMovie = movies.randomElement()!.title
	}
	
    var body: some View {
		 List {
			 if !movies.isEmpty {
				 Section(header: VStack {
					 Text("Watchlist")
						 .font(.largeTitle.weight(.black))
						 .foregroundStyle(.blue.gradient)
						 .padding()
					 HStack {
						 Label("Tittle", systemImage: "movieclapper")
						 Spacer()
						 Label("Genre", systemImage: "tag")
					 }
				 }) {
					 ForEach(movies) { movie in
						 HStack {
							 Text(movie.title)
								 .font(.title.weight(.light))
								 .padding(.vertical, 2)
							 
							 Spacer()
							 
							 Text(movie.genre.name)
								 .font(.footnote.weight(.medium))
								 .padding(.horizontal, 6)
								 .padding(.vertical, 3)
								 .background(
									Capsule()
										.stroke(lineWidth: 1)
								 )
								 .foregroundStyle(.tertiary)
						 }
						 .swipeActions{
							 Button(role: .destructive) {
								 withAnimation {
									 modelContext.delete(movie)
								 }
							 } label: {
								 Label("Delete", systemImage: "trash")
							 }
						 }
					 } //: FOREACH
				 } //: SECTION
			 }
		 } //: LIST
		 .overlay {
			 if movies.isEmpty {
				 EmptyListView()
			 }
		 }
		 .safeAreaInset(edge: .bottom, alignment: .center) {
			 HStack {
				 if movies.count >= 2 {
					 Button {
						 randomMovieGenerator()
						 isShowingAlert = true
					 } label: {
						 ButtonImageView(symbolName: "arrow.trianglehead.2.clockwise.rotate.90.circle.fill")
					 }
					 .alert(randomMovie, isPresented: $isShowingAlert) {
						 Button("OK", role: .cancel) {
							 isShowingAlert = false
						 }
					 }
					 .accessibilityLabel("Random Movie")
					 .sensoryFeedback(.success, trigger: isShowingAlert)
					 
					 Spacer()
				 }
				 
				 Button {
					 isSheetPresented.toggle()
				 } label: {
					 ButtonImageView(symbolName: "plus.circle.fill")
				 }
				 .accessibilityLabel("New Movie")
				 .sensoryFeedback(.success, trigger: isSheetPresented)
			 }
			 .padding(.horizontal)
		 }
		 .sheet(isPresented: $isSheetPresented) {
			 NewMovieFormView()
		 }
    }
}

#Preview("Sample Data") {
    ContentView()
		.modelContainer(Movie.preview)
}

#Preview("Empty List") {
    ContentView()
		.modelContainer(for: Movie.self, inMemory: true)
}
