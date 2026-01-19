//
//  ErrorHandler.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

import Foundation

enum ErrorHandler: LocalizedError {
    case badURL
    case errorParse
    case genericError(Error)
}
