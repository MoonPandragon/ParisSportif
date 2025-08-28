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


    var url: URL {
        switch self {
        case .league:
            return APIEndpoint.baseURL.appendingPathComponent("all_leagues.php")

        case .teams(let league):
            guard var components = URLComponents(url: APIEndpoint.baseURL.appendingPathComponent("search_all_teams.php"), resolvingAgainstBaseURL: false) else {
                fatalError("Failed to construct URL for teams endpoint")
            }
            components.queryItems = [URLQueryItem(name: "l", value: league)]
            guard let url = components.url else {
                fatalError("Failed to construct URL for teams endpoint")
            }
            return url
        }
    }

    var path: String {
        switch self {
        case .league:
            return "all_leagues.php"
        case .teams(let leagueId):
            return "/search_all_teams.php?l=\(leagueId)"
        }
    }
}

fileprivate enum Constants {
    internal static let theSportDBApiKey = "123"
}
