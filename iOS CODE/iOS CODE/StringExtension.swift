//
//  StringExtension.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

extension String {
    var encoded: String? {
        return self.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)
    }
}
