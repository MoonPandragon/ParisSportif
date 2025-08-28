//
//  UseCases+Dependencies.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Factory

public extension Container {

    var getLeagueUseCase: Factory<GetLeagueUseCase> {
        self { GetLeagueUseCaseImplementation() }
            .shared
    }

    var getTeamUseCase: Factory<GetTeamUseCase> {
        self { GetTeamUseCaseImplementation() }
            .shared
    }
}
