//
//  Repositories+Ext.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Factory

public extension Container {

    var leagueRepository: Factory<LeagueRepository> {
        self { LeagueRepositoryImplementation() }
            .shared
    }
}
