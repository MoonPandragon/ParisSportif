//
//  LeagueRepository.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Factory
import Foundation

public protocol SportsRepository {

    func fetchAllLeagues() async throws -> LeaguesResponseDTO
    func fetchTeamInLeague(league: String) async throws -> TeamsResponseDTO
}

final class SportsRepositoryImplementation: SportsRepository {


    // MARK: - Private properties

    private let httpClient = HttpClientImplementation()

    // MARK: - Methods

    func fetchAllLeagues() async throws -> LeaguesResponseDTO {
        try await httpClient.fetch(.league)
    }

    func fetchTeamInLeague(league: String) async throws -> TeamsResponseDTO {
        try await httpClient.fetch(.teams(league: league))
    }
}
