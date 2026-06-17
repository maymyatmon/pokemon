import Foundation

/// Ready-made networking layer for the PokeAPI (https://pokeapi.co).
/// No API key required. Candidate should call these methods from their
/// view model / view — no need to touch URLSession directly.
final class PokemonService {

    static let shared = PokemonService()

    private let baseURL = "https://pokeapi.co/api/v2"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    /// Fetches a page of Pokémon names + URLs.
    /// - Parameters:
    ///   - limit: how many results to return (PokeAPI default is 20)
    ///   - offset: pagination offset
    func fetchPokemonList(limit: Int = 151, offset: Int = 0) async throws -> [PokemonListItem] {
        guard let url = URL(string: "\(baseURL)/pokemon?limit=\(limit)&offset=\(offset)") else {
            throw NetworkError.invalidURL
        }

        let response: PokemonListResponse = try await fetch(url: url)
        return response.results
    }

    /// Fetches full detail for a single Pokémon by name (lowercase, e.g. "pikachu") or numeric id.
    func fetchPokemonDetail(name: String) async throws -> PokemonDetail {
        guard let url = URL(string: "\(baseURL)/pokemon/\(name.lowercased())") else {
            throw NetworkError.invalidURL
        }

        return try await fetch(url: url)
    }

    // MARK: - Generic fetch + decode helper

    private func fetch<T: Decodable>(url: URL) async throws -> T {
        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(from: url)
        } catch {
            throw NetworkError.requestFailed(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed(error)
        }
    }
}
