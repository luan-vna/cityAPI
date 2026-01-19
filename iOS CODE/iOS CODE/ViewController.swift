//
//  ViewController.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

import UIKit

class ViewController: UIViewController {
    
    private lazy var activityIndicatorView: UIActivityIndicatorView = {
        let view = UIActivityIndicatorView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.style = .large
        return view
    }()
    
    private lazy var searchTextField: UITextField = {
        let view = UITextField()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.delegate = self
        view.backgroundColor = .red
        return view
    }()
    
    private lazy var cityNameLabel: UILabel = {
        let view = UILabel()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.font = .systemFont(ofSize: 15)
        return view
    }()
    
    internal let viewModel: ViewModelInput = ViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startViews()
    }
}

extension ViewController: ViewConfiguration {
    
    func setupViews() {
        view.addSubview(activityIndicatorView)
        view.addSubview(searchTextField)
        view.addSubview(cityNameLabel)
        viewModel.delegate = self
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            activityIndicatorView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicatorView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            searchTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 22),
            searchTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            searchTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22),
            
            cityNameLabel.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 22),
            cityNameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            cityNameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22)
        ])
    }
}

extension ViewController: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text,
           let textRange = Range(range, in: text) {
           let updatedText = text.replacingCharacters(in: textRange,
                                                       with: string)
            viewModel.loadCity(updatedText)
        }
        return true
    }
}

extension ViewController: ViewModelOutput {
    
    func cityLoaded(_ city: CityModel) {
        cityNameLabel.text = city.name
    }
    
    func showLoading() {
        activityIndicatorView.startAnimating()
    }
    
    func hideLoading() {
        activityIndicatorView.stopAnimating()
    }
    
    func showError(_ message: String) {
        cityNameLabel.text = message
//        let alert = UIAlertController(title: "Attention", message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "Try again", style: .default, handler: { [weak self] _ in
//            self?.viewModel.loadCity(self?.searchTextField.text)
//        }))
//        present(alert, animated: true)
    }
}
