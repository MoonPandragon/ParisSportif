//
//  TeamEntity.swift
//  Domain
//
//  Created by Julien Pretet on 28/08/2025.
//

import Foundation

public struct TeamEntity: Identifiable {
    public let id: String
    public let name: String
    public let logo: URL?

    public init(id: String, name: String, logo: URL?) {
        self.id = id
        self.name = name
        self.logo = logo
    }
}
