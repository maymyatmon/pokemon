# pokemon — Live Coding Starter Project

A ready-to-clone Xcode project for live SwiftUI interviews. The networking
layer and data models are fully built; the candidate's job is to build the UI.

## Requirements

- Xcode 16+ (uses `objectVersion = 56`, generated Info.plist)
- iOS 17.0+ deployment target (so `@Observable`, `NavigationStack`, and modern
  SwiftUI APIs are all available)
- No API key, no `.env`, no secrets — PokeAPI (https://pokeapi.co) requires
  no authentication. Candidate just needs internet access on the simulator.

## What's already built

- `Models/PokemonListItem.swift` — decodes the `/pokemon` list endpoint,
  exposes a stable `id`, and a computed `spriteURL` so list rows can show an
  image without an extra network round-trip.
- `Models/PokemonDetail.swift` — decodes the `/pokemon/{name}` detail
  endpoint: types, stats, height/weight (with unit conversion helpers), and
  sprite/official-artwork URLs.
- `Networking/PokemonService.swift` — `async throws` methods
  `fetchPokemonList(limit:offset:)` and `fetchPokemonDetail(name:)`. Candidate
  calls these directly; no URLSession knowledge required.
- `Networking/NetworkError.swift` — typed errors (`invalidURL`,
  `requestFailed`, `invalidResponse`, `decodingFailed`, `serverError`), useful
  if you want to see how they handle/display errors.

## What's intentionally left blank

`Views/ContentView.swift` has TODO comments and a placeholder body. The
candidate builds:

1. A list of Pokémon (name + sprite) — tests `List`/`LazyVStack`,
   `AsyncImage`, basic state (`@State`, `.task`)
2. Tap-through to a detail screen — tests `NavigationStack`,
   `NavigationLink`, passing data between views
3. (stretch) Search/filter by name — tests state + filtering logic
4. (stretch) Loading and error states — tests handling async state beyond
   the happy path

They're free to restructure the file, add a ViewModel, split into more
views — whatever architecture they're comfortable with. The starter
intentionally doesn't impose MVVM/MV/TCA so you can see their own judgment.

## Quick sanity check before the interview

Clone fresh, open `pokemon.xcodeproj`, and run on a simulator. You
should see a navigation bar titled "Pokédex" and the placeholder text
"Build the Pokémon list here". If it doesn't build, check that Xcode's
selected scheme is "pokemon" and the deployment target matches your
Xcode version's available simulators.

## API reference for your own notes

- List: `GET https://pokeapi.co/api/v2/pokemon?limit=151&offset=0`
- Detail: `GET https://pokeapi.co/api/v2/pokemon/{name or id}`
- No auth, no rate-limit headers to manage for an interview-length session.
