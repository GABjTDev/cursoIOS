//
//  ApiNetwork.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 26/12/2026.
//

import Foundation

actor ApiNetwork {
    static let shared = ApiNetwork()

    struct Wrapper: Sendable {
        let results: [Superhero]
    }

    struct Superhero: Codable, Identifiable, Sendable {
        let id: Int
        let name: String
        let images: HeroImages
        let biography: Biography?
        let appearance: Appearance?
        let powerstats: Powerstats?
    }

    struct HeroImages: Codable, Sendable {
        let md: String
        let lg: String?
    }

    struct Biography: Codable, Sendable {
        let fullName: String?
        let publisher: String?
        let alignment: String?
        let placeOfBirth: String?
        let firstAppearance: String?
    }

    struct Appearance: Codable, Sendable {
        let gender: String?
        let race: String?
        let height: [String]?
        let weight: [String]?
        let eyeColor: String?
        let hairColor: String?
    }

    struct Powerstats: Codable, Sendable {
        let intelligence: Int?
        let strength: Int?
        let speed: Int?
        let durability: Int?
        let power: Int?
        let combat: Int?
    }

    private var cachedHeroes: [Superhero]?

    func getHeroesByQuery(query: String) async throws -> Wrapper {
        let searchText = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !searchText.isEmpty else {
            return Wrapper(results: [])
        }

        let heroes: [Superhero]
        if let cachedHeroes {
            heroes = cachedHeroes
        } else {
            guard let url = URL(string: "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json") else {
                throw URLError(.badURL)
            }

            let (data, response) = try await URLSession.shared.data(from: url)
            guard let response = response as? HTTPURLResponse,
                  (200...299).contains(response.statusCode) else {
                throw URLError(.badServerResponse)
            }

            heroes = try JSONDecoder().decode([Superhero].self, from: data)
            cachedHeroes = heroes
        }

        return Wrapper(results: heroes.filter { $0.name.localizedStandardContains(searchText) })
    }
}
