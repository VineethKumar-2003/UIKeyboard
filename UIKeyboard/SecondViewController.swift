//
//  SecondViewController.swift
//  UIKeyboard
//
//  Created by Vineeth Kumar G on 07/03/26.
//

import UIKit

class SecondViewController: UIViewController {
    
    var textField: UITextField = {
        let field: UITextField = .init(frame: .zero)
        field.translatesAutoresizingMaskIntoConstraints = false
        field.placeholder = "Name"
        field.backgroundColor = .lightGray
        field.layer.cornerRadius = 5
        return field
    }()
    
    lazy var toolbar: UIToolbar = {
        let tool = UIToolbar()
        tool.barStyle = .default
        tool.backgroundColor = .systemGray6
        tool.isTranslucent = false
        tool.sizeToFit()

        let spaceArea = UIBarButtonItem(systemItem: .flexibleSpace)
        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .plain,
            target: self,
            action: #selector(doneButtonPressed(sender:))
        )

        tool.setItems([spaceArea, doneButton], animated: false)
        return tool
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupTextField()
    }
}

extension SecondViewController {
    @objc private func doneButtonPressed(sender: UIBarButtonItem) {
        textField.resignFirstResponder()
    }
}

extension SecondViewController {
    func setupTextField() {
        view.addSubview(textField)
        
        textField.inputAccessoryView = toolbar
        
        NSLayoutConstraint.activate([
            textField.leadingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.leadingAnchor, constant: 10),
            textField.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor, constant: 10),
            textField.trailingAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.trailingAnchor, constant: -10),
            textField.heightAnchor.constraint(equalToConstant: 55)
        ])
    }
}

