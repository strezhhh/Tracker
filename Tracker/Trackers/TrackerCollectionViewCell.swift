
import UIKit

// Класс описывает ячейку коллекции
final class TrackerCollectionViewCell: UICollectionViewCell {
        
    var closureDidTapDoneButton: ((UInt) -> Void)?
    
    private var tracker: Tracker?
    
   // private var isDone: Bool
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.textColor = .ypWhite
        label.font = Fonts.YPRegular12.font
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.numberOfLines = 2
        return label
    }()

    private lazy var trackerColorView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 16
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var emojiButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .ypWhite.withAlphaComponent(0.3)
        button.layer.cornerRadius = 12
        button.titleLabel?.font = Fonts.YPRegular12.font
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var schedule: [UInt]?
    
    private var countDaysLabel: UILabel = {
        let label = UILabel()
        label.textColor = .ypBlack
        label.font = Fonts.YPRegular12.font
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .left
        label.numberOfLines = 1
        return label
    }()
    
    private lazy var doneButton: UIButton = {
        let button = UIButton()
        button.tintColor = .ypWhite
        button.layer.cornerRadius = 17
        button.addTarget(self, action: #selector(didTapDoneButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupAddSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupTracker(with tracker: Tracker) {
        self.tracker = tracker
        nameLabel.text = tracker.name
        emojiButton.setTitle(tracker.emoji ?? "", for: .normal)
        schedule = tracker.schedule
        trackerColorView.backgroundColor = tracker.color
        doneButton.backgroundColor = tracker.color
    }
    
    // Обработчик нажатия на кнопку + в ячейке
    @objc private func didTapDoneButton() {
        //setupDoneButton(isDone: isDone)
        guard let tracker = self.tracker else { return }
        closureDidTapDoneButton?(tracker.id)
    }
    
    // метод обновляет лейбл дней
    func setupCountDaysLabel(count: Int) {
        let word = changeWordDay(for: count)
        countDaysLabel.text = "\(count) \(word)"
    }
    
    // приватный метод определит склонение день/дня/дней
    private func changeWordDay(for number: Int) -> String {
        let twoNumbers = number % 100
        switch twoNumbers {
        case 11, 12, 13, 14:
            return "дней"
        default:
            let oneNumber = number % 10
            switch oneNumber {
            case 0, 5, 6, 7, 8, 9:
                return "дней"
            case 1:
                return "день"
            default:
                return "дня"
            }
        }
        
//        let number = number % 10
//        switch number {
//        case 0, 5, 6, 7, 8, 9:
//            return "дней"
//        case 1:
//            let numbers = number % 100
//            switch numbers {
//            case 11, 12, 13, 14:
//                return "дней"
//            default:
//                return "день"
//            }
//        case 2, 3, 4:
//            let numbers = count % 100
//            switch numbers {
//            case 12, 13, 14:
//                return "дней"
//            default:
//                return "дня"
//            }
//        }
    
    }
    
    // метод меняет изображение ячейки согласно присланному значению
    func setupDoneButton(isDone: Bool) {
        let imageName = isDone ? "checkmark" : "plus"
        doneButton.setImage(UIImage(systemName: imageName), for: .normal)
        doneButton.backgroundColor = tracker?.color?.withAlphaComponent(
            isDone ? (0.3) : 1
        )
    }
    
    
    // добавляем элементы в ячейку
    private func setupAddSubviews() {
        contentView.addSubview(trackerColorView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(emojiButton)
        contentView.addSubview(countDaysLabel)
        contentView.addSubview(doneButton)
    }

    // установим констрейнты для элементов ячейки
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            trackerColorView.topAnchor.constraint(equalTo: contentView.topAnchor),
            trackerColorView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            trackerColorView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            trackerColorView.heightAnchor.constraint(equalToConstant: 90),
            
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            nameLabel.bottomAnchor.constraint(equalTo: trackerColorView.bottomAnchor, constant: -12),

            emojiButton.topAnchor.constraint(equalTo: trackerColorView.topAnchor, constant: 12),
            emojiButton.leadingAnchor.constraint(equalTo: trackerColorView.leadingAnchor, constant: 12),
            emojiButton.widthAnchor.constraint(equalToConstant: 24),
            emojiButton.heightAnchor.constraint(equalToConstant: 24),
            
            countDaysLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            countDaysLabel.topAnchor.constraint(equalTo: trackerColorView.bottomAnchor, constant: 16),
            
            doneButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            doneButton.centerYAnchor.constraint(equalTo: countDaysLabel.centerYAnchor),
            doneButton.widthAnchor.constraint(equalToConstant: 34),
            doneButton.heightAnchor.constraint(equalToConstant: 34),
        ])
    }


}

