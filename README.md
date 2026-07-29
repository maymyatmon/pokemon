# Pokémon – SwiftUI Live Coding Exercise

This repository contains a starter Xcode project for the live coding interview.

Your task is to build the user interface using **SwiftUI** while consuming the provided API layer. The networking code and data models have already been implemented, so you can focus on the UI and application architecture.

## Requirements

* Xcode 16 or later
* iOS 17.0+
* Internet connection (the project uses the public PokeAPI)
* No API keys or additional setup required

---

## What's Already Implemented

The following components are provided:

### Models

* `Models/PokemonListItem.swift`

  * Decodes the Pokémon list endpoint.
  * Provides a stable `id`.
  * Includes a computed `spriteURL` for displaying Pokémon images.

* `Models/PokemonDetail.swift`

  * Decodes the Pokémon detail endpoint.
  * Includes Pokémon types, stats, height, weight, sprite URLs, and official artwork.

### Networking

* `Networking/PokemonService.swift`

  * `fetchPokemonList(limit:offset:)`
  * `fetchPokemonDetail(name:)`

  Both methods use Swift's `async/await`, so you can call them directly without implementing any networking logic.

* `Networking/NetworkError.swift`

  * Provides typed networking errors that you may use when handling failures.

---

## Your Tasks

Build the UI using SwiftUI.

### Required

1. Display a list of Pokémon.

   * Show each Pokémon's name.
   * Display its sprite image.
   * Load the data using the provided API.

2. Navigate to a detail screen.

   * Tapping a Pokémon should navigate to a detail view.
   * Display relevant information from the detail endpoint (for example: artwork, types, height, weight, stats, etc.).

### Optional (Stretch Goals)

* Add search/filter functionality by Pokémon name.
* Display loading states while data is being fetched.
* Handle and display networking errors gracefully.
* Feel free to organise the code using your preferred architecture (MVVM, Observable objects, separate views, etc.).

---

## Starter State

`Views/ContentView.swift` contains a placeholder implementation with TODO comments. You are free to modify it, split it into multiple views, or introduce additional files as needed.

---

## API Reference

List Pokémon

```
GET https://pokeapi.co/api/v2/pokemon?limit=151&offset=0
```

Get Pokémon Details

```
GET https://pokeapi.co/api/v2/pokemon/{name or id}
```

No authentication is required.

Good luck, and have fun!

