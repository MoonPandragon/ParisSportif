//
//  GetTeamsUseCase.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Data
import Factory

public protocol GetTeamUseCase {
    func execute(team: String) async throws -> [TeamEntity]
}

public extension GetTeamUseCase {
    func callAsFunction(team: String) async throws -> [TeamEntity] {
        try await execute(team: team)
    }
}

final class GetTeamUseCaseImplementation: GetTeamUseCase {

    // MARK: - Dependencies
    @Injected(\.sportsRepository) private var leagueRepository

    // MARK: - Method
    @MainActor
    public func execute(team: String) async throws -> [TeamEntity] {
        let response = try await leagueRepository.fetchTeamInLeague(team: team)
        return Mappers.map(teamDTO: response)
    }
}
