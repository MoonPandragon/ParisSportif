//
//  APIEndpoint.swift
//  Data
//
//  Created by Julien Pretet on 28/08/2025.
//

import Foundation

enum APIEndpoint {
    case teams(league: String)
    case league
    
    static var baseURL: URL {
        guard let url = URL(string: "https://www.thesportsdb.com/api/v1/json/\(Constants.theSportDBApiKey)/") else {
            fatalError("Invalid base URL")
        }
        return url
    }
    
    
    var path: String {
        switch self {
        case .league:
            return "all_leagues.php"
        case .teams(let leagueId):
            return "/lookup_all_teams.php?id=\(leagueId)"
        }
    }
    
    var url: URL {
        APIEndpoint.baseURL.appendingPathComponent(path)
    }
}

fileprivate enum Constants {
    internal static let theSportDBApiKey = "123"
}
