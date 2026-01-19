//
//  ViewConfiguration.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

protocol ViewConfiguration: AnyObject {
    
    func startViews()
    
    func setupViews()
    func setupConstraints()
}

extension ViewConfiguration {
    func startViews() {
        setupViews()
        setupConstraints()
    }
}
