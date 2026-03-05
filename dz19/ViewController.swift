//
//  ViewController.swift
//  dz19
//
//  Created by Akhmed Mongush on 04/03/2026.
//

import UIKit

class ViewController: UIViewController {
    private let label = UILabel()
    private let button = UIButton()
    private var isAttributedStyle = false
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties ()
        setupSubviews()
        setupConstraints()
        
    }
    
    private func setupViewProperties() {
        if let image = UIImage(named: "background") {
            view.backgroundColor = UIColor(patternImage: image)
        }
    }
    private func setupSubviews() {
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        label.text = "There is neither happiness nor misery in the world; there is only the comparison of one state with another, nothing more. He who has felt the deepest grief is best able to experience supreme happiness."
        
        label.shadowColor = .black.withAlphaComponent(0.3)
        label.shadowOffset = CGSize(width: 1, height: 1)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Change Text", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 0.5, green: 0.3, blue: 0.1, alpha: 0.7)
        button.layer.cornerRadius = 25
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.white.cgColor
        button.titleLabel?.font = UIFont(name: "Georgia", size: 16) ?? .systemFont(ofSize: 16, weight: .medium)
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 2, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.3
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        view.addSubview(label)
        view.addSubview(button)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            label.widthAnchor.constraint(equalToConstant: 250),
            
            button.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.widthAnchor.constraint(equalToConstant: 100),
            button.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc private func buttonTapped() {
        isAttributedStyle.toggle()
        
        if isAttributedStyle {
            applyAttributedStyle()
        } else {
            applyOriginalStyle()
        }
    }
    
    private func applyOriginalStyle() {
        label.attributedText = nil
        label.text = "There is neither happiness nor misery in the world; there is only the comparison of one state with another, nothing more. He who has felt the deepest grief is best able to experience supreme happiness."
        label.font = .systemFont(ofSize: 17)
        label.textColor = .black
        label.textAlignment = .center
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.shadowColor = .black.withAlphaComponent(0.3)
        label.shadowOffset = CGSize(width: 1, height: 1)
    }
    
    private func applyAttributedStyle() {
        let attributedString = NSMutableAttributedString(
            string: label.text ?? "",
                   attributes: [
                       .font: UIFont(name: "Georgia", size: 18) ?? .systemFont(ofSize: 18, weight: .regular),
                       .foregroundColor: UIColor(red: 0.2, green: 0.2, blue: 0.3, alpha: 1.0),
                       .kern: 0.8,
                       .obliqueness: 0.1,
                       .underlineStyle: NSUnderlineStyle.single.rawValue,
                       .underlineColor: UIColor.brown.withAlphaComponent(0.3),
                   ]
               )
               
        if let text = label.text, text.count >= 1 {
            let firstCharRange = NSRange(location: 0, length: 1)
            attributedString.addAttributes([
                .font: UIFont(name: "Georgia-Bold", size: 48) ?? .systemFont(ofSize: 48, weight: .bold),
                .foregroundColor: UIColor(red: 0.6, green: 0.3, blue: 0.1, alpha: 1.0),
                .backgroundColor: UIColor(white: 0.95, alpha: 0.3),
                .kern: 2.0,
                .baselineOffset: 5
            ], range: firstCharRange)
        }
        
        let keywords = ["happiness", "misery", "grief", "comparison", "supreme"]
        let text = label.text ?? ""
        
        for keyword in keywords {
            let range = (text as NSString).range(of: keyword)
            if range.location != NSNotFound {
                attributedString.addAttributes([
                    .font: UIFont(name: "Georgia-BoldItalic", size: 20) ?? .systemFont(ofSize: 20, weight: .bold),
                    .foregroundColor: UIColor(red: 0.5, green: 0.25, blue: 0.1, alpha: 1.0),
                    .underlineStyle: NSUnderlineStyle.double.rawValue,
                    .underlineColor: UIColor.brown.withAlphaComponent(0.5),
                    .textEffect: NSAttributedString.TextEffectStyle.letterpressStyle
                ], range: range)
            }
        }
        
        let phraseRange = (text as NSString).range(of: "comparison of one state with another")
        if phraseRange.location != NSNotFound {
            attributedString.addAttributes([
                .font: UIFont(name: "Georgia-Italic", size: 20) ?? .systemFont(ofSize: 20, weight: .medium),
                .foregroundColor: UIColor(red: 0.4, green: 0.2, blue: 0.05, alpha: 1.0),
                .backgroundColor: UIColor(white: 0.9, alpha: 0.2),
                .expansion: 0.2,
                .kern: 1.2
            ], range: phraseRange)
        }
  
               
        let shadow = NSShadow()
        shadow.shadowColor = UIColor(red: 0.3, green: 0.15, blue: 0.05, alpha: 0.4)
        shadow.shadowOffset = CGSize(width: 2, height: 2)
        shadow.shadowBlurRadius = 3
        attributedString.addAttribute(.shadow, value: shadow, range: NSRange(location: 0, length: min(30, attributedString.length)))
        
        let lightShadow = NSShadow()
        lightShadow.shadowColor = UIColor.gray.withAlphaComponent(0.2)
        lightShadow.shadowOffset = CGSize(width: 1, height: 1)
        lightShadow.shadowBlurRadius = 1
        attributedString.addAttribute(.shadow, value: lightShadow, range: NSRange(location: 30, length: max(0, attributedString.length - 30)))
                       
        label.attributedText = attributedString
    }
    
}
