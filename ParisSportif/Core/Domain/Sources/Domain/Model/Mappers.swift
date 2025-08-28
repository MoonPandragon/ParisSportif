//
//  Mappers.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data

public enum Mappers {
    public static func map(leagueDTO: LeaguesResponseDTO) -> [LeagueEntity] {
        leagueDTO.leagues.map { LeagueEntity(id: $0.id, name: $0.name) }
    }

    public static func map(teamDTO: TeamsResponseDTO) -> [TeamEntity] {
        teamDTO.teams.map { TeamEntity(id: $0.id, name: $0.name, logo: $0.logo) }
    }
}
