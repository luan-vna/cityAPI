//
//  ViewModel.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

import Foundation

protocol ViewModelInput: AnyObject {
    
    var delegate: ViewModelOutput? { get set }
    
    func loadCity(_ text: String?)
}

protocol ViewModelOutput: AnyObject {
    
    func cityLoaded(_ city: CityModel)
    
    func showLoading()
    
    func hideLoading()
    
    func showError(_ message: String)
}

class ViewModel: ViewModelInput {
    
    private var searchTimer: Timer?

    weak var delegate: ViewModelOutput?
    
    private var search: String = ""
    
    private var weatherService: WeatherServiceProtocol
    
    init(weatherService: WeatherServiceProtocol = WeatherService()) {
        self.weatherService = weatherService
    }
    
    func loadCity(_ text: String?) {
        search = text ?? ""
        searchTimer?.invalidate()
        searchTimer = Timer(timeInterval: 500, repeats: false, block: { [weak self] _ in
            self?.searchTimer?.invalidate()
            self?.executeSearch()
        })
        searchTimer?.fire()
    }
    
    private func executeSearch() {
        delegate?.showLoading()
        weatherService.searchCity(search) { [weak self] result in
            self?.delegate?.hideLoading()
            switch result {
            case .success(let success):
                guard let city = success.results?.first else {
                    self?.delegate?.showError("No city found.")
                    return
                }
                self?.delegate?.cityLoaded(city)
            case .failure(let failure):
                self?.delegate?.showError(failure.localizedDescription)
            }
        }
    }
}
