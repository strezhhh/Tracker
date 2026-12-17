
import UIKit


// Класс создания нового трекера
final class CreateTrackerViewController: UIViewController {
    
    // Поле ввода названия трекера
    private lazy var nameNewTrackerField: UITextField = {
        let textField = PaddedTextField()
        textField.layer.cornerRadius = 16
        textField.backgroundColor = .ypBackground
        textField.placeholder = LocalizedStrings.newTrackerStubName
        textField.font = Fonts.YPRegular17.font
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.clearButtonMode = .whileEditing
        return textField
    }()
    
    private lazy var titleLengthError: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.newTrackerLengthError
        label.font = Fonts.YPRegular17.font
        label.textColor = .ypRed
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupColorBackground()
        setupAddSubviews()
        setupConstraints()
        nameNewTrackerField.delegate = self
    }
    
    // добавляем элементы в view
    private func setupAddSubviews() {
        view.addSubview(nameNewTrackerField)
        view.addSubview(titleLengthError)
        //        view.addSubview(emojiButton)
        //        view.addSubview(countDaysLabel)
        //        view.addSubview(doneButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            nameNewTrackerField.topAnchor.constraint(equalTo: view.topAnchor, constant: 80),
            nameNewTrackerField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            nameNewTrackerField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            nameNewTrackerField.heightAnchor.constraint(equalToConstant: 75),
            
            titleLengthError.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLengthError.topAnchor.constraint(equalTo: nameNewTrackerField.bottomAnchor, constant: 8)
        ])
    }
    
    
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    private func setupNameNewTrackerField () {
        
    }
    
}

extension CreateTrackerViewController: UITextFieldDelegate {
    
    // добавим ограничение на количество симовлов
    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        guard
            let currentText = textField.text,
            let stringRange = Range(range, in: currentText) else {
            return false
        }
        
        let updatedText = currentText.replacingCharacters(
            in: stringRange,
            with: string
        )
        
        if updatedText.count >= 38 {
            titleLengthError.isHidden = false
            return false
        } else {
            titleLengthError.isHidden = true
            return true
        }
    }
    
    // Метод обрабатывающий нажатие крестика в поле UITextField
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        titleLengthError.isHidden = true
        return true
    }
}



//
//#Preview {
//    CreateTrackerViewController()
//}
