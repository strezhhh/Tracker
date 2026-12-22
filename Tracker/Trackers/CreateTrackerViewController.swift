
import UIKit
import Logging

// Класс создания нового трекера
final class CreateTrackerViewController: UIViewController {
    
    // MARK: - Private Properties
    
    // Кложура для метода нажатия кнопки Готово в Расписании
    private lazy var scheduleSuccessButtonTapped: (([WeekDay]) -> Void) = { [weak self] days in
        guard let self else {
            AppLogger.error("Self пустой")
            return
        }
        self.selectedDay = days
        setupScheduleSelectedLabel()
        categorySelectedLabel.isHidden = false
        self.isTimeMakeCreateButtonActive()
    }
    
    // Кложура для метода нажатия кнопки "Создать"
    var closureDidTapCreateButton: ((TrackerCategory) -> Void)?
    
    // Переменная хранит название для нового трекера
    private var nameNewTracker: String?
    
    // Переменная хранит выбранную категорию
    private var selectedCategory: Category?
    
    // Переменная хранит выбранную Emoji
    private var selectedEmoji: EmojiCollection?
    
    // Переменная хранит выбранный цвет
    private var selectedColor: TrackerColorPalette?
    
    // TODO!
    // Тут хранится расписание
    private var selectedDay: [WeekDay]?
    
    private var newTracker: TrackerCategory?
    
    // View для скролла
    private let scrollViewContainer: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Контейнер для содержимого страницы
    private var contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Лейбл с фразой "Новая привычка"
    private lazy var titleNewTrackerLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.NewTracker.title //.newTrackerTitle
        label.font = Fonts.YPRegular16.font
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Поле ввода названия трекера
    private lazy var nameNewTrackerField: UITextField = {
        let textField = PaddedTextField()
        textField.layer.cornerRadius = 16
        textField.backgroundColor = .ypBackground
        textField.placeholder = LocalizedStrings.NewTracker.namePlaceholder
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
        label.text = LocalizedStrings.NewTracker.lengthError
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
            nameNewTrackerField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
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
        button.backgroundColor = .ypBackground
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
        button.backgroundColor = .ypBackground
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        button.addTarget(self, action: #selector(didTapScheduleButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var categoryTitleLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.YPRegular17.font
        label.textAlignment = .left
        label.text = LocalizedStrings.NewTracker.category //.newTrackerButtonCategory
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var categorySelectedLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.YPRegular17.font
        label.textColor = .ypGray
        label.textAlignment = .left
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var categoryLabelStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            categoryTitleLabel,
            categorySelectedLabel
        ])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 2
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var scheduleTitleLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.YPRegular17.font
        label.textAlignment = .left
        label.text = LocalizedStrings.NewTracker.schedule
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var scheduleSelectedLabel: UILabel = {
        let label = UILabel()
        label.font = Fonts.YPRegular17.font
        label.textColor = .ypGray
        label.textAlignment = .left
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var scheduleLabelStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            scheduleTitleLabel,
            scheduleSelectedLabel
        ])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 2
        stack.isUserInteractionEnabled = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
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
    
    // Контейнер для кнопоки Категории
    private lazy var containerForCategoryButtons: UIView = {
        let container = UIView()
        let checkMark = makeCheckMarkImageView()
        container.addSubview(categoryButton)
        container.addSubview(categoryLabelStack)
        container.addSubview(checkMark)
        container.translatesAutoresizingMaskIntoConstraints = false
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            
            categoryButton.topAnchor.constraint(equalTo: container.topAnchor),
            categoryButton.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            categoryButton.widthAnchor.constraint(equalTo: container.widthAnchor),
            categoryButton.heightAnchor.constraint(equalToConstant: 75),
            categoryButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            
            categoryLabelStack.leadingAnchor.constraint(equalTo: categoryButton.leadingAnchor, constant: 16),
            categoryLabelStack.centerYAnchor.constraint(equalTo: categoryButton.centerYAnchor),
            
            checkMark.centerYAnchor.constraint(equalTo: categoryButton.centerYAnchor),
            checkMark.widthAnchor.constraint(equalToConstant: 24),
            checkMark.heightAnchor.constraint(equalToConstant: 24),
            checkMark.trailingAnchor.constraint(equalTo: categoryButton.trailingAnchor, constant: -16),
        ])
        return container
    }()
    
    // Контейнер для кнопоки Расписание
    private lazy var containerForScheduleButtons: UIView = {
        let container = UIView()
        let checkMark = makeCheckMarkImageView()
        container.addSubview(scheduleButton)
        container.addSubview(scheduleLabelStack)
        container.addSubview(checkMark)
        container.translatesAutoresizingMaskIntoConstraints = false
        container.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            
            scheduleButton.topAnchor.constraint(equalTo: container.topAnchor),
            scheduleButton.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            scheduleButton.widthAnchor.constraint(equalTo: container.widthAnchor),
            scheduleButton.heightAnchor.constraint(equalToConstant: 75),
            scheduleButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            
            scheduleLabelStack.leadingAnchor.constraint(equalTo: scheduleButton.leadingAnchor, constant: 16),
            scheduleLabelStack.centerYAnchor.constraint(equalTo: scheduleButton.centerYAnchor),
            
            checkMark.centerYAnchor.constraint(equalTo: scheduleButton.centerYAnchor),
            checkMark.widthAnchor.constraint(equalToConstant: 24),
            checkMark.heightAnchor.constraint(equalToConstant: 24),
            checkMark.trailingAnchor.constraint(equalTo: scheduleButton.trailingAnchor, constant: -16),
        ])
        return container
    }()
    
    // Контейнер для кнопок Категория и Расписание
    private lazy var containerForCategoryScheduleButtons: UIView = {
        let container = UIView()
        container.addSubview(containerForCategoryButtons)
        container.addSubview(containerForScheduleButtons)
        container.addSubview(separatorLineView)
        container.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containerForCategoryButtons.topAnchor.constraint(equalTo: container.topAnchor),
            containerForCategoryButtons.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            containerForCategoryButtons.widthAnchor.constraint(equalTo: container.widthAnchor),
            containerForCategoryButtons.heightAnchor.constraint(equalToConstant: 75),
            
            containerForScheduleButtons.topAnchor.constraint(equalTo: containerForCategoryButtons.bottomAnchor),
            containerForScheduleButtons.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            containerForScheduleButtons.widthAnchor.constraint(equalTo: container.widthAnchor),
            scheduleButton.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            
            separatorLineView.topAnchor.constraint(equalTo: containerForCategoryButtons.bottomAnchor),
            separatorLineView.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            separatorLineView.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            separatorLineView.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            separatorLineView.heightAnchor.constraint(equalToConstant: 1 / UIScreen.main.scale),
        ])
        return container
    }()
    
    // Кнопка Отменить
    private lazy var cancelButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.NewTracker.cancel, for: .normal)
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
        button.setTitle(LocalizedStrings.NewTracker.create, for: .normal)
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
    
    // Контейнер заглушка для имитации скрола
    private var containerEmoji: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Lifecycle
    
    init(closureDidTapCreateButton:  @escaping ((TrackerCategory) -> Void)) {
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
        nameNewTracker = textField.text ?? nil
        print(nameNewTracker ?? "Имя: nil")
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
        view.addSubview(scrollViewContainer)
        scrollViewContainer.addSubview(contentView)
        contentView.addSubview(titleNewTrackerLabel)
        contentView.addSubview(containerForName)
        contentView.addSubview(containerForCategoryScheduleButtons)
        contentView.addSubview(containerForCancelAndCreateButtons)
        contentView.addSubview(containerEmoji)
        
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
            
            scrollViewContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollViewContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollViewContainer.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollViewContainer.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollViewContainer.contentLayoutGuide.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollViewContainer.contentLayoutGuide.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollViewContainer.contentLayoutGuide.leadingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollViewContainer.frameLayoutGuide.widthAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollViewContainer.contentLayoutGuide.trailingAnchor),
            
            titleNewTrackerLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            titleNewTrackerLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            containerForName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
            containerForName.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerForName.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerForNameHeightConstraint,
            
            containerForCategoryScheduleButtons.topAnchor.constraint(equalTo: containerForName.bottomAnchor, constant: 0),
            containerForCategoryScheduleButtons.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerForCategoryScheduleButtons.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            containerEmoji.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerEmoji.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerEmoji.topAnchor.constraint(equalTo: containerForCategoryScheduleButtons.bottomAnchor, constant: 16),
            containerEmoji.heightAnchor.constraint(equalToConstant: 350),
            
            
            containerForCancelAndCreateButtons.topAnchor.constraint(equalTo: containerEmoji.bottomAnchor, constant: 20),
            containerForCancelAndCreateButtons.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerForCancelAndCreateButtons.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerForCancelAndCreateButtons.heightAnchor.constraint(equalToConstant: 60),
            containerForCancelAndCreateButtons.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20 )
            
            
        ])
    }
    
    private func setupScheduleSelectedLabel() {
        guard let selectedDay else {
            return
        }
        if selectedDay.count == WeekDay.allCases.count {
            scheduleSelectedLabel.text = LocalizedStrings.WeekDay.allDay
            scheduleSelectedLabel.isHidden = false
        } else {
            let title = WeekDay.allCases
                .filter { selectedDay.contains($0) }
                .map { $0.shortTitle }
                .joined(separator: ", ")
            scheduleSelectedLabel.text = title
            scheduleSelectedLabel.isHidden = false
        }
    }
    
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    @objc private func didTapCategoryButton() {
        // сейчас пока ставим заглушку
        selectedCategory = Category.allCases.randomElement()
        categorySelectedLabel.text = selectedCategory?.rawValue
        categorySelectedLabel.isHidden = false
        print("category")
    }
    
    @objc private func didTapScheduleButton() {
        setupScheduleViewController()
        print("schedule")
    }
    
    // Метод подготовит модальное окно для выбора расписания
    private func setupScheduleViewController() {
        let viewController = ScheduleViewController(
            closureDidTapSuccessButton: scheduleSuccessButtonTapped,
            selectedDay: selectedDay ?? [])
        present(viewController, animated: true)
    }
    
    // Метод проверит пора ли дать активность кнопке "Создать"
    // на основе заполненности названия, категории и расписания
    // если пора то сделает кнопку активной.
    private func isTimeMakeCreateButtonActive() {
        if nameNewTracker != nil &&
            selectedDay != nil &&
            selectedCategory != nil {
            createButtonEnabled()
        } else {
            createButtonDisabled()
        }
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
        // проверяем, что все необходимые переменные заполнены
        guard
            let nameNewTracker,
            let selectedCategory,
            let selectedDay
                else {
            AppLogger.error("Название или выбранная категория или выбранные дни")
            return
        }
        // временно сделаем рандомный выбор цвета из массива цветов
        let randomColor = TrackerColorPalette.colors.randomElement()
        newTracker = TrackerCategory(
            title: selectedCategory,
            trackers: [
                Tracker(
                    id: UUID(),
                    name: nameNewTracker,
                    color: randomColor,
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: selectedDay,
                )
            ])
        if let newTracker {
            closureDidTapCreateButton?(newTracker)
            print(newTracker)
            
        }
        print("create")
        dismiss(animated: true)
        
    }
    
    @objc private func nameNewTrackerFieldDidChange() {
        isTimeMakeCreateButtonActive()
        nameNewTracker = nameNewTrackerField.text ?? nil
    }
    
    @objc private func dismissKeyboard() {
        isTimeMakeCreateButtonActive()
        view.endEditing(true)
    }
    
}

// extension CreateTrackerViewController: UITextFieldDelegate

extension CreateTrackerViewController: UITextFieldDelegate {
    
    // добавим ограничение на количество символов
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
            isTimeMakeCreateButtonActive()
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
        isTimeMakeCreateButtonActive()
        return true
    }
}
