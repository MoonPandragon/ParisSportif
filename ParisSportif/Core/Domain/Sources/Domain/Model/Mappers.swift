//
//  Mappers.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data
import Foundation

public enum Mappers {
    public static func map(leagueDTO: LeaguesResponseDTO) -> [LeagueEntity] {
        leagueDTO.leagues.map { LeagueEntity(id: $0.id, name: $0.name) }
    }

    public static func map(teamDTO: TeamsResponseDTO) -> [TeamEntity] {
        teamDTO.teams
            .map { TeamEntity(id: $0.id, name: $0.name, logo: URL(string: $0.logo ?? "")) }
            .sorted { $0.name > $1.name }
            .enumerated()
            .filter { $0.offset % 2 == 0 }
            .map { $0.element }
    }
}
