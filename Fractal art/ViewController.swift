//
//  ViewController.swift
//  Fractal art
//
//  Created by  Егор Шуляк on 7.12.21.
//

import UIKit

class ViewController: UIViewController {
    
//    var center = CGPoint
//    var zoomVal: Double = 1.4
    
    private lazy var zoomInButton: UIButton = {
       let button = UIButton()
        button.addTarget(self, action: #selector(zoomInButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("+", for: .normal)
        button.setTitleColor(.black, for: .normal)
        return button
    }()
    private lazy var zoomOutButton: UIButton = {
       let button = UIButton()
        button.addTarget(self, action: #selector(zoomOutButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("-", for: .normal)
        button.setTitleColor(.black, for: .normal)
        return button
    }()
    @IBOutlet var mandelbrotView: MandelbrotView!
    @IBOutlet var count: UILabel!
    @IBAction func reset(_ sender:UIButton) {
        mandelbrotView.createMandelbrotRectFor(complex: Complex(), zoomVal: 1.4)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        mandelbrotView.translatesAutoresizingMaskIntoConstraints = false
        // Center MandelbrotView and make it square with width equal to the view's width
        NSLayoutConstraint.activate([
            mandelbrotView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mandelbrotView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            mandelbrotView.widthAnchor.constraint(equalTo: view.widthAnchor),
            mandelbrotView.heightAnchor.constraint(equalTo: mandelbrotView.widthAnchor)
        ])
        
        setupUI()
        mandelbrotView.createMandelbrotRectFor(complex: Complex(), zoomVal: 1.4)
    }
    
    
    @objc private func zoomInButtonTapped(_ sender: UIButton) {
        
    }
    
    @objc private func zoomOutButtonTapped(_ sender: UIButton) {
        
    }
    
    func setupUI() {
        view.addSubview(zoomInButton)
        view.addSubview(zoomOutButton)
        view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            zoomInButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant:  -16),
            zoomInButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant:  16),
            
            zoomOutButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant:  16),
            zoomOutButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant:  16),
        ])
    }

}
