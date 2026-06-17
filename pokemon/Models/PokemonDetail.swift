import Foundation

/// Full detail response from GET /pokemon/{id or name}
/// Only decodes the fields useful for the interview UI task — PokeAPI's real
/// payload has many more fields (abilities, moves, held_items, etc).
struct PokemonDetail: Decodable, Identifiable {
    let id: Int
    let name: String
    let height: Int   // decimetres, per PokeAPI
    let weight: Int    // hectograms, per PokeAPI
    let sprites: Sprites
    let types: [PokemonTypeSlot]
    let stats: [PokemonStatSlot]

    var displayName: String {
        name.capitalized
    }

    /// Converts decimetres -> metres for display, e.g. 7 -> "0.7 m"
    var heightInMeters: String {
        String(format: "%.1f m", Double(height) / 10.0)
    }

    /// Converts hectograms -> kilograms for display, e.g. 69 -> "6.9 kg"
    var weightInKilograms: String {
        String(format: "%.1f kg", Double(weight) / 10.0)
    }

    struct Sprites: Decodable {
        let front_default: String?
        let other: OtherSprites?

        /// Prefer the higher-res official artwork when available, fall back to front_default.
        var bestImageURL: URL? {
            if let artwork = other?.officialArtwork?.front_default {
                return URL(string: artwork)
            }
            if let front = front_default {
                return URL(string: front)
            }
            return nil
        }
    }

    struct OtherSprites: Decodable {
        let officialArtwork: OfficialArtwork?

        enum CodingKeys: String, CodingKey {
            case officialArtwork = "official-artwork"
        }
    }

    struct OfficialArtwork: Decodable {
        let front_default: String?
    }

    struct PokemonTypeSlot: Decodable, Identifiable {
        let slot: Int
        let type: NamedResource

        var id: Int { slot }
    }

    struct PokemonStatSlot: Decodable, Identifiable {
        let base_stat: Int
        let stat: NamedResource

        var id: String { stat.name }
    }

    struct NamedResource: Decodable {
        let name: String
        let url: String
    }
}
