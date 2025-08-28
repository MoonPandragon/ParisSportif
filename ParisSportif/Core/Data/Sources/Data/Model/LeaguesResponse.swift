//
//  LeaguesResponse.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Foundation

public struct LeaguesResponseDTO: Decodable {
    public let leagues: [LeagueDTO]
}

public struct LeagueDTO: Decodable, Identifiable {
    public let id: String
    public let name: String
    public let sport: String

    enum CodingKeys: String, CodingKey {
        case id = "idLeague"
        case name = "strLeague"
        case sport = "strSport"
    }
}
