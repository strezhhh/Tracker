
import UIKit
import Logging

// Класс создания нового трекера
final class CreateTrackerViewController: UIViewController {
    
    // MARK: - Private Properties
    
    // Кложура для метода нажатия кнопки Готово в Расписании
    private lazy var scheduleSuccessButtonTapped: (([WeekDay]) -> Void) = { [weak self] days in
        guard let self else {
            Applogger.error("Self пустой")
            return
        }
        self.selectedDay = days
    }
    
    // Кложура для метода нажатия кнопки "Создать"
    var closureDidTapCreateButton: ((Tracker) -> Void)?
    
    // Переменная хранит название для нового трекера
    private var nameNewTracker: String = ""
    
    // Пока тут заглушка для категорий
    private var selectedCategory: Category = Category.home
    
    // Тут хранится расписание
    private var selectedDay: [WeekDay] = []
    
    private var newTracker: Tracker?
    
    // Лейбл с фразой "Новая привычка"
    private lazy var titleNewTrackerLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.newTrackerTitle
        label.font = Fonts.YPRegular16.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Поле ввода названия трекера
    private lazy var nameNewTrackerField: UITextField = {
        let textField = PaddedTextField()
        textField.layer.cornerRadius = 16
        textField.backgroundColor = .ypBackground
        textField.placeholder = LocalizedStrings.newTrackerStubName
        textField.font = Fonts.YPRegular17.font
        textField.addTarget(
            self,
            action: #selector(nameNewTrackerFieldDidChange),
            for: .editingChanged
        )
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.clearButtonMode = .whileEditing
        return textField
    }()
    
    // Лейбл с ошибкой о длине названия
    private lazy var titleLengthError: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.newTrackerLengthError
        label.font = Fonts.YPRegular17.font
        label.textColor = .ypRed
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Контейнер для поля названия и лейбла с ошибкой
    private lazy var containerForName: UIView = {
        let view = UIView()
        //view.backgroundColor = .ypRed
        view.addSubview(nameNewTrackerField)
        view.addSubview(titleLengthError)
        view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            nameNewTrackerField.topAnchor.constraint(equalTo: view.topAnchor),
            nameNewTrackerField.widthAnchor.constraint(equalTo: view.widthAnchor),
            nameNewTrackerField.heightAnchor.constraint(equalToConstant: 75),
            
            titleLengthError.topAnchor.constraint(equalTo: nameNewTrackerField.bottomAnchor, constant: 8),
            titleLengthError.centerXAnchor.constraint(equalTo: nameNewTrackerField.centerXAnchor),
        ])
        titleLengthError.isHidden = true
        return view
    }()
    
    // Будем обращаться к констреинту высоты контейнера для кнопок через свойство
    private var containerForNameHeightConstraint: NSLayoutConstraint!
    
    // Кнопка Категории
    private lazy var categoryButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.newTrackerButtonCategory, for: .normal)
        button.contentHorizontalAlignment = .left
        button.configuration = config
        button.setTitleColor(.ypBlack, for: .normal)
        button.setTitleColor(.ypGray, for: .highlighted)
        button.titleLabel?.font = Fonts.YPRegular17.font
        button.backgroundColor = .ypBackground
        button.tintColor = .ypBlack
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        button.addTarget(self, action: #selector(didTapCategoryButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // Кнопка Расписание
    private lazy var scheduleButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.newTrackerButtonSchedule, for: .normal)
        button.contentHorizontalAlignment = .left
        button.configuration = config
        button.setTitleColor(.ypBlack, for: .normal)
        button.setTitleColor(.ypGray, for: .highlighted)
        button.titleLabel?.font = Fonts.YPRegular17.font
        button.tintColor = .ypBlack
        button.backgroundColor = .ypBackground
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        button.addTarget(self, action: #selector(didTapScheduleButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // Конфиг для отступа текста в кнопке
    private lazy var config: UIButton.Configuration = {
        var config = UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(
            top: 0,
            leading: 16,
            bottom: 0,
            trailing: 0
        )
        config.titleAlignment = .leading
        return config
    }()
    
    // Линия разделителя между кнопками Категории и Расписание
    private lazy var separatorLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .ypGray
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private func makeCheckMarkImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "ChevronIcon")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }
    
    // Контейнер для кнопок Категория и Расписание
    private lazy var containerForCategoryScheduleButtons: UIView = {
        let container = UIView()
        let checkMarkCategory = makeCheckMarkImageView()
        let checkMarkSchedule = makeCheckMarkImageView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(categoryButton)
        container.addSubview(scheduleButton)
        container.addSubview(separatorLineView)
        container.addSubview(checkMarkCategory)
        container.addSubview(checkMarkSchedule)
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            categoryButton.topAnchor.constraint(equalTo: container.topAnchor),
            categoryButton.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            categoryButton.widthAnchor.constraint(equalTo: container.widthAnchor),
            categoryButton.heightAnchor.constraint(equalToConstant: 75),
            
            scheduleButton.topAnchor.constraint(equalTo: categoryButton.bottomAnchor),
            scheduleButton.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            scheduleButton.widthAnchor.constraint(equalTo: container.widthAnchor),
            scheduleButton.heightAnchor.constraint(equalToConstant: 75),
            scheduleButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            
            separatorLineView.topAnchor.constraint(equalTo: categoryButton.bottomAnchor),
            separatorLineView.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            separatorLineView.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLineView.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            separatorLineView.heightAnchor.constraint(equalToConstant: 1),
            
            checkMarkCategory.centerYAnchor.constraint(equalTo: categoryButton.centerYAnchor),
            checkMarkCategory.widthAnchor.constraint(equalToConstant: 24),
            checkMarkCategory.heightAnchor.constraint(equalToConstant: 24),
            checkMarkCategory.trailingAnchor.constraint(equalTo: categoryButton.trailingAnchor, constant: -16),
            
            checkMarkSchedule.centerYAnchor.constraint(equalTo: scheduleButton.centerYAnchor),
            checkMarkSchedule.widthAnchor.constraint(equalToConstant: 24),
            checkMarkSchedule.heightAnchor.constraint(equalToConstant: 24),
            checkMarkSchedule.trailingAnchor.constraint(equalTo: scheduleButton.trailingAnchor, constant: -16),
            
        ])
        return container
    }()
    
    // Кнопка Отменить
    private lazy var cancelButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.newTrackerButtonCancel, for: .normal)
        button.contentHorizontalAlignment = .center
        button.setTitleColor(.ypRed, for: .normal)
        button.setTitleColor(.ypGray, for: .highlighted)
        button.titleLabel?.font = Fonts.YPRegular16.font
        button.backgroundColor = .ypWhite
        button.layer.masksToBounds = true
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.ypRed.cgColor
        button.layer.cornerRadius = 16
        button.addTarget(self, action: #selector(didTapCancelButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    
    // Кнопка Создать
    private lazy var createButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.newTrackerButtonCreate, for: .normal)
        button.contentHorizontalAlignment = .center
        button.setTitleColor(.ypWhite, for: .normal)
        button.setTitleColor(.ypLightGray, for: .highlighted)
        button.titleLabel?.font = Fonts.YPRegular16.font
        button.backgroundColor = .ypGray
        button.isEnabled = false
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.addTarget(self, action: #selector(didTapCreateButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // Контейнер для кнопок Отменить и Создать
    private lazy var containerForCancelAndCreateButtons: UIView = {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(cancelButton)
        container.addSubview(createButton)
        container.translatesAutoresizingMaskIntoConstraints = false
        
        let indent: CGFloat = 16
        let interval: CGFloat = 9
        let width = ( view.bounds.width - indent * 2 - interval ) / 2
        NSLayoutConstraint.activate([
            cancelButton.topAnchor.constraint(equalTo: container.topAnchor),
            cancelButton.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            cancelButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            cancelButton.widthAnchor.constraint(equalToConstant: width),
            
            
            createButton.topAnchor.constraint(equalTo: container.topAnchor),
            createButton.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            createButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            createButton.widthAnchor.constraint(equalToConstant: width),
            
        ])
        return container
    }()
    
    // MARK: - Lifecycle
    
    init(closureDidTapCreateButton:  @escaping ((Tracker) -> Void)) {
        self.closureDidTapCreateButton = closureDidTapCreateButton
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupColorBackground()
        setupAddSubviews()
        setupConstraints()
        setupDelegateForNameNewTrackerField()
        dismissKeyboardByTapping()
    }
    
    // MARK: - Methods
    
    // Метод уберет клавиатуру по нажатию на Enter
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        nameNewTracker = textField.text ?? ""
        print(nameNewTracker)
        textField.resignFirstResponder()
        return true
    }
    
    // MARK: - Private Methods
    
    private func setupDelegateForNameNewTrackerField() {
        nameNewTrackerField.delegate = self
    }
    
    // Метод отслеживает тап в пустое место и убирает клавиатуру
    private func dismissKeyboardByTapping() {
        let tapping = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        
        tapping.cancelsTouchesInView = false
        view.addGestureRecognizer(tapping)
    }
    
    // добавляем элементы в view
    private func setupAddSubviews() {
        view.addSubview(titleNewTrackerLabel)
        view.addSubview(containerForName)
        view.addSubview(containerForCategoryScheduleButtons)
        view.addSubview(containerForCancelAndCreateButtons)
    }
    
    // Меняем высоту контейнера для названия трекера на 113
    private func setupContainerForNameHeightConstraint113() {
        containerForNameHeightConstraint.constant = 113
        titleLengthError.isHidden = false
        self.view.layoutIfNeeded()
    }
    
    // Меняем высоту контейнера для названия трекера на 99
    private func setupContainerForNameHeightConstraint99() {
        containerForNameHeightConstraint.constant = 99
        titleLengthError.isHidden = true
        self.view.layoutIfNeeded()
    }
    
    
    private func setupConstraints() {
        containerForNameHeightConstraint = containerForName.heightAnchor.constraint(equalToConstant: 99)
        NSLayoutConstraint.activate([
            titleNewTrackerLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 24),
            titleNewTrackerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            containerForName.topAnchor.constraint(equalTo: view.topAnchor, constant: 80),
            containerForName.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            containerForName.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            containerForNameHeightConstraint,
            
            containerForCategoryScheduleButtons.topAnchor.constraint(equalTo: containerForName.bottomAnchor, constant: 0),
            containerForCategoryScheduleButtons.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            containerForCategoryScheduleButtons.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            containerForCancelAndCreateButtons.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            containerForCancelAndCreateButtons.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            containerForCancelAndCreateButtons.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            containerForCancelAndCreateButtons.heightAnchor.constraint(equalToConstant: 60),
        ])
    }
    
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    @objc private func didTapCategoryButton() {
        print("category")
    }
    
    @objc private func didTapScheduleButton() {
        setupScheduleViewController()
        print("schedule")
    }
    
    // Метод подготовит модальное окно создания нового трекера
    private func setupScheduleViewController() {
        let viewController = ScheduleViewController(
            closureDidTapSuccessButton: scheduleSuccessButtonTapped,
            selectedDay: selectedDay)
        present(viewController, animated: true)
    }
    
    // Метод даст активность кнопке "Создать"
    private func createButtonEnabled() {
        createButton.isEnabled = true
    }
    
    // Метод выключит активность кнопке "Создать"
    private func createButtonDisabled() {
        createButton.isEnabled = false
    }
    
    @objc private func didTapCancelButton() {
        dismiss(animated: true)
        print("Cancel")
    }
    
    @objc private func didTapCreateButton() {
        newTracker = Tracker(
            id: UUID(),
            name: nameNewTracker,
            color: .ypRed,
            emoji: EmojiCollection.emojis[5],
            schedule: selectedDay,
            category: selectedCategory
        )
        if let newTracker {
            closureDidTapCreateButton?(newTracker)
            print(newTracker)
            
        }
        print("create")
        dismiss(animated: true)
        
    }
    
    @objc private func nameNewTrackerFieldDidChange() {
        nameNewTracker = nameNewTrackerField.text ?? ""
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
}

// extension CreateTrackerViewController: UITextFieldDelegate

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
        
        if updatedText.count >= 1 {
            createButtonEnabled()
        } else {
            createButtonDisabled()
        }
        
        if updatedText.count >= 38 {
            setupContainerForNameHeightConstraint113()
            return false
        } else {
            setupContainerForNameHeightConstraint99()
            return true
        }
    }
    
    // Метод обрабатывающий нажатие крестика в поле UITextField
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        setupContainerForNameHeightConstraint99()
        return true
    }
}
