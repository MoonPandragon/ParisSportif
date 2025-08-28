//
//  LeagueRepository.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Factory
import Foundation

public protocol LeagueRepository {

    func fetchAllLeagues() async throws -> LeaguesResponseDTO
    func fetchTeamInLeague() async throws -> LeaguesResponseDTO
}

final class LeagueRepositoryImplementation: LeagueRepository {


    // MARK: - Dependencies

//    @Injected(\.userWebService) private var userWebService

    // MARK: - Methods

    func fetchAllLeagues() async throws -> LeaguesResponseDTO {
        .init(leagues: [])
    }

    func fetchTeamInLeague() async throws -> LeaguesResponseDTO {
        .init(leagues: [])
    }
}
