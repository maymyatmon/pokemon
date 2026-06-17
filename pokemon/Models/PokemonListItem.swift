import Foundation

/// A single entry from the `/pokemon` list endpoint.
/// Note: PokeAPI's list endpoint only gives us a name + URL to fetch full details later.
struct PokemonListItem: Decodable, Identifiable, Hashable {
    let name: String
    let url: String

    /// PokeAPI URLs look like https://pokeapi.co/api/v2/pokemon/25/
    /// We pull the trailing ID out so we have a stable Identifiable id
    /// and so we can build sprite URLs without an extra network call.
    var id: Int {
        let trimmed = url.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        let components = trimmed.split(separator: "/")
        return Int(components.last ?? "0") ?? 0
    }

    /// Official artwork sprite, built from the id — lets list rows show an image
    /// without waiting on the detail endpoint.
    var spriteURL: URL? {
        URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png")
    }

    var displayName: String {
        name.capitalized
    }
}

/// Top-level response from GET /pokemon?limit=&offset=
struct PokemonListResponse: Decodable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [PokemonListItem]
}
