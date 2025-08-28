//
//  GetTeamsUseCase.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data
import Factory

public protocol GetTeamUseCase {
    func execute(league: String) async throws -> [TeamEntity]
}

public extension GetTeamUseCase {
    func callAsFunction(league: String) async throws -> [TeamEntity] {
        try await execute(league: league)
    }
}

final class GetTeamUseCaseImplementation: GetTeamUseCase {

    // MARK: - Dependencies
    @Injected(\.sportsRepository) private var leagueRepository

    // MARK: - Method
    @MainActor
    public func execute(league: String) async throws -> [TeamEntity] {
        let response = try await leagueRepository.fetchTeamInLeague(league: league)
        return Mappers.map(teamDTO: response)
    }
}
