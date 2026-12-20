
import UIKit
import Logging

final class TrackersViewController: UIViewController {
    
    // MARK: - Private Properties
    
    // Трекеры разложенные по категориям
    // тут храняться все трекеры и это главный источник данных
    private var categories: [TrackerCategory] = [
        TrackerCategory(
            title: Category.important,
            trackers: [
                Tracker(
                    id: UUID(),
                    name: "Подтянуться",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
                Tracker(
                    id: UUID(),
                    name: "Отжаться",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
                Tracker(
                    id: UUID(),
                    name: "Пробежаться",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
                Tracker(
                    id: UUID(),
                    name: "Сделать пресс",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
                Tracker(
                    id: UUID(),
                    name: "Берпи",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
            ]),
        TrackerCategory(
            title: Category.home,
            trackers: [
                Tracker(
                    id: UUID(),
                    name: "Постирать форму",
                    color: ColorCollection.colors.randomElement(),
                    emoji: EmojiCollection.emojis.randomElement(),
                    schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
                ),
            ])
        
    ]
    
    // Массив записей
    private var trackerRecords: [TrackerRecord] = []
    
    // Отсортированный массив видимых трекеров на выбранный день
    private var visibleTrackersCategory: [TrackerCategory] = []
    
    private let stubImageIdentifier = "stubImage"
    
    private let TrackerCollectionViewHeaderIdentifier = "TrackerCollectionViewHeader"
    
    // Кложура для метода нажатия кнопки + в ячейке
    private lazy var forDoneButtonTapped: ((UUID) -> Void) = { [weak self] trackerID in
        guard let self else {
            Applogger.error("Self пустой")
            return
        }
        let selectedDate = Calendar.current.startOfDay(for: datePicker.date)
        
        // Если выбранная дата больше чем сегодня, то выходим из метода и ничего не делаем
        if Calendar.current.startOfDay(for: Date()) < selectedDate {
            return
        }
        
        // проверим есть ли запись с текущим trackerId и выбранной датой
        if let index = trackerRecords.firstIndex(where: {
            // проверяем что встреченный перебором ID тождествен переданному
            $0.id == trackerID &&
            // И день у встреченного трекера совпадает с текущим днем
            Calendar.current.isDate($0.date, inSameDayAs: selectedDate)
        } ) {
            // если есть удалим запись
            trackerRecords.remove(at: index)
        } else {
            // если нет, то сформируем модель и внесем запись
            let record = TrackerRecord(
                id: trackerID,
                date: selectedDate
            )
            trackerRecords.append(record)
        }
        for (section, category) in visibleTrackersCategory.enumerated() {
            if let row = category.trackers.firstIndex(where: {
                $0.id == trackerID
            }) {
                let indexPath = IndexPath(row: row, section: section)
                collectionView.reloadItems(at: [indexPath])
                break
            }
        }
    }
    
    // Кложура для метода нажатия кнопки "Создать" в CreateTrackerViewController
    private lazy var forCreateButtonTapped: ((TrackerCategory) -> Void) = { [weak self] newCategory in
        guard let self else { return }
        if let index = categories.firstIndex(where: {
            $0.title == newCategory.title
        }) {
            let oldCategory = categories[index]
            
            categories[index] = TrackerCategory(
                title: oldCategory.title,
                trackers: oldCategory.trackers + newCategory.trackers
            )
        } else {
            categories.append(newCategory)
        }
        visibleTrackersCategory = trackersForSelectedDate(datePicker.date)
        collectionView.reloadData()
        showHiddenStub()
    }
    
    // Список категорий и вложенных в них трекеров
    private var categories: [TrackerCategory]?
    
    // Массив трекеров (на время разработки моковый массив)
    // private var trackers: [Tracker] = []
    
    // переменная хранит датапикер
    private lazy var datePicker: UIDatePicker = {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        let currentDate = Date()
        let calendar = Calendar.current
        let minDate = calendar.date(byAdding: .year, value: -10, to: currentDate)
        let maxDate = calendar.date(byAdding: .year, value: 10, to: currentDate)
        datePicker.minimumDate = minDate
        datePicker.maximumDate = maxDate
        datePicker.addTarget(self, action: #selector(datePickerValueChanged(_:)), for: .valueChanged)
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        return datePicker
    }()
    
    // переменная хранит изображение-заглушку
    private lazy var stubImage: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: stubImageIdentifier)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    // Переменная хранит текст-заглушку
    private lazy var stubLabel: UILabel = {
        let label = UILabel()
        let style = Fonts.YPRegular12
        label.attributedText = NSAttributedString(
            string: LocalizedStrings.stubLabel,
            attributes: [
                .font: style.font,
                .foregroundColor: style.color
            ]
        )
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Переменная хранит сборку-заглушку
    private lazy var stubContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stubImage)
        view.addSubview(stubLabel)
        NSLayoutConstraint.activate([
            stubImage.topAnchor.constraint(equalTo: view.topAnchor),
            stubImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stubImage.widthAnchor.constraint(equalToConstant: 80),
            stubImage.heightAnchor.constraint(equalToConstant: 80),
            
            stubLabel.topAnchor.constraint(equalTo: stubImage.bottomAnchor, constant: 8),
            stubLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        return view
    }()
    
    // переменная хранит коллекцию трекеров
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(TrackerCollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        
        return collectionView
    }()
    
    // Кнопка Фильтры
    private lazy var filterButton: UIButton = {
        let button = UIButton()
        button.setTitle(LocalizedStrings.trackersFilter, for: .normal)
        button.contentHorizontalAlignment = .center
        button.setTitleColor(.ypWhite, for: .normal)
        button.titleLabel?.font = Fonts.YPRegular17.font
        button.backgroundColor = .ypBlue
        button.layer.masksToBounds = true
        button.layer.cornerRadius = 16
        button.addTarget(self, action: #selector(didTapFilterButton), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // Поисковая строка
    private lazy var searchController: UISearchController = {
        let controller = UISearchController()
        controller.searchBar.placeholder = LocalizedStrings.searchControllerPlaceholder
        controller.obscuresBackgroundDuringPresentation = false
        return controller
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUINavigationBar()
        setupColorBackground()
        setupStub()
        setupVisibleTrackersFirstTime()
        showHiddenStub()
        registerTrackersHeader()
        addBottomEmptySpace()
    }
    
    // MARK: - Private Methods
    
    // Метод зарегистрирует свойство Header в коллекцию
    private func registerTrackersHeader() {
        collectionView.register(
            TrackerCollectionViewHeader.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: TrackerCollectionViewHeaderIdentifier
        )
    }
    
    // Метод добавить дополнительное пространство внизу таблицы
    private func addBottomEmptySpace() {
        collectionView.contentInset.bottom = 100
    }
    
    // Настроит цвет фона экрана
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    private func showHiddenStub() {
        stubContainer.isHidden = visibleTrackersCategory.isEmpty ? false : true
    }
    
    // Метод покажет заглушку
    private func setupStub() {
        view.addSubview(stubContainer)
        NSLayoutConstraint.activate([
            stubContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stubContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
    // Сборка UINavigationBar
    private func setupUINavigationBar() {
        setupButtonPlus()
        setupLargeTitle()
        setupSearchController()
        addCollection()
        setupDatePicker()
        setupFilterButton()
    }
    
    // Добавляем коллекцию с пустым полем снизу
    private func addCollection() {
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }
    
    // Добавляем DatePicker в NavigationBar
    private func setupDatePicker() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            customView: datePicker
        )
        NSLayoutConstraint.activate([
            datePicker.widthAnchor.constraint(equalToConstant: 100),
        ])
    }
    
    // Настраиваем кнопку + в NavigationBar
    private func setupButtonPlus() {
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(named: "AddTrackerIcon")?.withRenderingMode(.alwaysTemplate),
            style: .plain,
            target: self,
            action: #selector(didTapAddTrackerButton)
        )
        navigationItem.leftBarButtonItem?.tintColor = .black
    }
    
    // NavigatorBar. Настраиваем большой заголовок
    private func setupLargeTitle() {
        navigationItem.title = LocalizedStrings.trackersTitle
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationController?.navigationBar.largeTitleTextAttributes = [
            .font: Fonts.YPBold34.font,
            .foregroundColor: UIColor.ypBlack
        ]
    }
    
    // Метод добавит кнопку Фильтры
    private func setupFilterButton() {
        view.addSubview(filterButton)
        NSLayoutConstraint.activate([
            filterButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            filterButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            filterButton.widthAnchor.constraint(equalToConstant: 114),
            filterButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    
    // метод отфильтрует трекеры по видимости
    private func trackersForSelectedDate(_ date: Date) -> [TrackerCategory] {
        let weekday = Calendar.current.component(.weekday, from: date)
        guard let selectedWeekDay = WeekDay(rawValue: UInt(weekday)) else {
            return []
        }
        return categories.compactMap { category in
            let filteredTrackers = category.trackers.filter { tracker in
                if let schedule = tracker.schedule {
                    return schedule.contains(selectedWeekDay)
                } else {
                    return true
                }
            }
            guard !filteredTrackers.isEmpty else {
                return nil
            }
            return TrackerCategory(
                title: category.title,
                trackers: filteredTrackers
            )
        }
    }
    
    // NavigatorBar SearchController
    private func setupSearchController() {
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        searchController.searchResultsUpdater = self
    }
    
    // Метод подготовит модальное окно создания нового трекера
    private func setupCreateTrackerViewController() {
        let viewController = CreateTrackerViewController(closureDidTapCreateButton: forCreateButtonTapped)
        present(viewController, animated: true)
    }
    
    // Обработчик кнопки "Добавить трекер"
    @objc private func didTapAddTrackerButton() {
        setupCreateTrackerViewController()
    }
    
    // Обработчик выбора даты
    @objc private func datePickerValueChanged(_ sender: UIDatePicker) {
        sender.resignFirstResponder()
        let selectedDate = sender.date
        visibleTrackersCategory = trackersForSelectedDate(selectedDate)
        collectionView.reloadData()
        showHiddenStub()
    }
    
    // Обработчик нажатия на кнопку Фильтр
    @objc private func didTapFilterButton() {
        print("Фильтры")
    }
    
    private func setupVisibleTrackersFirstTime() {
        let today = Calendar.current.startOfDay(for: Date())
        visibleTrackersCategory = trackersForSelectedDate(today)
    }
    
}

// MARK: - extension TrackersViewController: UICollectionViewDataSource

extension TrackersViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        print("Количество трекеров: \(visibleTrackersCategory[section].trackers.count)")
        return visibleTrackersCategory[section].trackers.count
    }
    
    // Выставим количество секций
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return visibleTrackersCategory.count
    }
    
    // создаем ячейку и задаем кложуру для обработки нажатия на doneButton
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as? TrackerCollectionViewCell else {
            Applogger.error("Не удалось создать ячейку TrackerCollectionViewCell")
            return UICollectionViewCell()
        }
        
        let tracker = visibleTrackersCategory[indexPath.section].trackers[indexPath.item]
        cell.setupTracker(with: tracker)
        
        // Передаем кложуру в ячейку
        cell.closureDidTapDoneButton = forDoneButtonTapped
        
        // сразу пересчитаем количество таких записей (дней)
        let countDays = trackerRecords.count { record in
            record.id == tracker.id
        }
        // и передадим в лейбл ячейки
        cell.setupCountDaysLabel(count: countDays)
        
        // нужно высчитать isDone для ячейки
        let isDone = trackerRecords.contains { record in
            record.id == tracker.id &&
            Calendar.current.isDate(record.date, inSameDayAs: datePicker.date)
        }
        cell.setupDoneButton(isDone: isDone)
        return cell
    }
}

// MARK: - extension TrackersViewController: UICollectionViewDelegateFlowLayout

extension TrackersViewController: UICollectionViewDelegateFlowLayout {
    
    // Зададим динамическую ширину и константу-высоту ячейки
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let indent: CGFloat = 16
        let interval: CGFloat = 9
        let cellWidth = ( collectionView.bounds.width - indent * 2 - interval ) / 2
        let cellHeight: CGFloat = 148
        
        return CGSize(width: cellWidth, height: cellHeight)
    }
    
    // Зададим отступы между столбцами
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 9
    }
    
    // Задаим отступы между ячейками в секции
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        0
    }
    
    // Задаим отступы для секций
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        insetForSectionAt section: Int
    ) -> UIEdgeInsets {
        UIEdgeInsets(top: 12, left: 16, bottom: 16, right: 16)
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        guard let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: TrackerCollectionViewHeaderIdentifier,
            for: indexPath) as? TrackerCollectionViewHeader else {
            return UICollectionReusableView()
        }
        
        let title = categories[indexPath.section].title
        header.setTitleLabel(with: title)
        return header
    }
    
    
    // Размер Хедера
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        
        CGSize(width: collectionView.frame.width, height: 18)
    }
    
}

// MARK: - extension TrackersViewController: UISearchResultsUpdating

extension TrackersViewController: UISearchResultsUpdating {
    
    // Метод поиска. Только не понятно надо ли искать трекер который не соответствует сегодняшней дате?
    // Пока реализован поиск по всем трекерам независимо от выбранной даты
    func updateSearchResults(for searchController: UISearchController) {
        let searchingText = searchController.searchBar.text ?? ""
        if searchingText.isEmpty {
            visibleTrackersCategory = trackersForSelectedDate(datePicker.date)
        } else {
            visibleTrackersCategory = categories.compactMap { category in
                let filteredTrackers = category.trackers.filter { tracker in
                    tracker.name.localizedCaseInsensitiveContains(searchingText)
                }
                guard !filteredTrackers.isEmpty else {
                    return nil
                }
                return TrackerCategory (
                    title: category.title,
                    trackers: filteredTrackers
                )
            }
        }
        collectionView.reloadData()
        showHiddenStub()
    }
    
}


