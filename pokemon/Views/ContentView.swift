import SwiftUI

// MARK: - Interview Task
//
// The networking layer (PokemonService) and models (PokemonListItem, PokemonDetail)
// are already built and working. Your job is to build the UI.
//
// Suggested order:
//   1. Fetch the Pokémon list on appear and show it (name + sprite image) in a List
//   2. Tapping a row navigates to a detail screen showing types + stats
//   3. (stretch) Add a search bar to filter the list by name
//   4. (stretch) Show a loading indicator while fetching, and an error view if it fails
//
// Feel free to restructure this file, split into more views, add a ViewModel — whatever
// architecture you're most comfortable with.

struct ContentView: View {

    // TODO: Add state to hold the fetched list, loading state, and error state.
    // e.g. @State private var pokemon: [PokemonListItem] = []

    var body: some View {
        NavigationStack {
            // TODO: Replace this placeholder with your list UI.
            Text("Build the Pokémon list here")
                .foregroundStyle(.secondary)
                .navigationTitle("Pokédex")
        }
        // TODO: Trigger the initial fetch, e.g. with .task { }
    }
}

#Preview {
    ContentView()
}
