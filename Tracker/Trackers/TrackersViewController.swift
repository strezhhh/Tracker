
import UIKit
import Logging

final class TrackersViewController: UIViewController {
    
    // MARK: - Private Properties
    
    private let stubImageIdentifier = "stubImage"
    
    // Кложура для метода нажатия кнопки + в ячейке
    private lazy var forDoneButtonTapped: ((UUID) -> Void) = { [weak self] trackerID in
        guard let self else {
            Applogger.error("Self пустой")
            return
        }
        let selectedDate = Calendar.current.startOfDay(for: datePicker.date)
        
        // проверим есть ли запись с текущим trackerId и выбранной датой
        if let index = trackerRecords.firstIndex(where: {
            $0.id == trackerID &&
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
        if let index = visibleTrackers.firstIndex(where: { $0.id == trackerID }) {
            let indexPath = IndexPath(row: index, section: 0)
            collectionView.reloadItems(at: [indexPath])
        }
    }
    
    // Кложура для метода нажатия кнопки "Создать" в CreateTrackerViewController
    private lazy var forCreateButtonTapped: ((Tracker) -> Void) = { [weak self] newTracker in
        self?.trackers.append(newTracker)
        self?.collectionView.reloadData()
    }
    
    // Список категорий и вложенных в них трекеров
    private var categories: [TrackerCategory]?
    
    // Массив трекеров (на время разработки моковый массив)
    private var trackers: [Tracker] = [
        Tracker(
            id: UUID(),
            name: "Постирать форму и заправить кровать",
            color: .ypColorSelection1,
            emoji: EmojiCollection.emojis[3],
            schedule: nil,
        ),
        Tracker(
            id: UUID(),
            name: "Пробежать 5 км",
            color: .ypColorSelection3,
            emoji: EmojiCollection.emojis[2],
            schedule: [WeekDay.friday, WeekDay.sunday, WeekDay.monday],
        ),
        //        Tracker(
        //            id: UUID(),
        //            name: "Доделать спринт",
        //            color: .ypColorSelection4,
        //            emoji: EmojiCollection.emojis[5],
        //            schedule: [2],
        //        ),
        //        Tracker(
        //            id: UUID(),
        //            name: "Пробежать 5 км",
        //            color: .ypColorSelection3,
        //            emoji: EmojiCollection.emojis[4],
        //            schedule: [3],
        //        ),
        //        Tracker(
        //            id: UUID(),
        //            name: "Пробежать 5 км",
        //            color: .ypColorSelection3,
        //            emoji: EmojiCollection.emojis[5],
        //            schedule: [4],
        //        ),
        //        Tracker(
        //            id: UUID(),
        //            name: "Пробежать 5 км",
        //            color: .ypColorSelection3,
        //            emoji: EmojiCollection.emojis[6],
        //            schedule: [5],
        //        ),
        //        Tracker(
        //            id: UUID(),
        //            name: "Пробежать 5 км",
        //            color: .ypColorSelection3,
        //            emoji: EmojiCollection.emojis[7],
        //            schedule: [6],
        //        ),
        //                Tracker(
        //                    id: UUID(),
        //                    name: "Пробежать 5 км",
        //                    color: .ypColorSelection3,
        //                    emoji: EmojiCollection.emojis[8],
        //                    schedule: [7],
        //                ),
        //                Tracker(
        //                    id: UUID(),
        //                    name: "Пробежать 5 км",
        //                    color: .ypColorSelection8,
        //                    emoji: EmojiCollection.emojis[9],
        //                    schedule: [7, 2],
        //                ),
        //                Tracker(
        //                    id: UUID(),
        //                    name: "Пробежать 5 км",
        //                    color: .ypColorSelection5,
        //                    emoji: EmojiCollection.emojis[10],
        //                    schedule: [3, 4],
        //                ),
        //                Tracker(
        //                    id: UUID(),
        //                    name: "Пробежать 5 км",
        //                    color: .ypColorSelection8,
        //                    emoji: EmojiCollection.emojis[10],
        //                    schedule: [5, 6],
        //                ),
        //                Tracker(
        //                    id: UUID(),
        //                    name: "Пробежать 10 км",
        //                    color: .ypColorSelection6,
        //                    emoji: EmojiCollection.emojis[11],
        //                    schedule: [4],
        //                ),
    ]
    
    // Массив записей
    private var trackerRecords: [TrackerRecord] = []
    
    // Отсортированный массив видимых трекеров на выбранный день
    private var visibleTrackers: [Tracker] = []
    
    // MARK: - private Lazy Properties
    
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
    
    // переменная хранит коллекцию
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(TrackerCollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        
        return collectionView
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUINavigationBar()
        setupColorBackground()
        setupStub()
        setupVisibleTrackersFirstTime()
        showHiddenStub()
    }
    
    // MARK: - Private Methods
    
    // Настроит цвет фона экрана
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    private func showHiddenStub() {
        stubContainer.isHidden = visibleTrackers.isEmpty ? false : true
    }
    
    // Метод покажет заглушку
    private func setupStub() {
        view.addSubview(stubContainer)
        NSLayoutConstraint.activate([
            stubContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stubContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
    
    // MARK: - UINavigationBar Private Methods
    
    // Сборка UINavigationBar
    private func setupUINavigationBar() {
        setupButtonPlus()
        setupLargeTitle()
        setupSearchController()
        addCollection()
        setupDatePicker()
    }
    
    // тестовое задание Добавить коллекцию
    private func addCollection() {
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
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
            image: UIImage(systemName: "plus"),
            style: .plain,
            target: self,
            action: #selector(didTapAddTrackerButton)
        )
    }
    
    // NavigatorBar. Настраиваем большой заголовок
    private func setupLargeTitle() {
        navigationItem.title = LocalizedStrings.trackersTitle
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
    }
    
    // метод отфильтрует трекеры по видимости
    private func trackersForSelectedDate(_ date: Date) -> [Tracker] {
        let weekday = Calendar.current.component(.weekday, from: date)
        guard let selectedWeekDay = WeekDay(rawValue: UInt(weekday)) else {
            return []
        }
        return trackers.filter { tracker in
            if let schedule = tracker.schedule {
                return schedule.contains(selectedWeekDay)//UInt(weekday))
            } else {
                return true
            }
        }
    }
    
    // NavigatorBar SearchController
    private func setupSearchController() {
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.placeholder = "Поиск"
        searchController.obscuresBackgroundDuringPresentation = false
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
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
    @objc func datePickerValueChanged(_ sender: UIDatePicker) {
        sender.resignFirstResponder()
        let selectedDate = sender.date
        visibleTrackers = trackersForSelectedDate(selectedDate)
        collectionView.reloadData()
        showHiddenStub()
    }
    
    private func setupVisibleTrackersFirstTime() {
        let today = Calendar.current.startOfDay(for: Date())
        visibleTrackers = trackersForSelectedDate(today)
    }
    
}

extension TrackersViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        print("Количество трекеров: \(trackers.count)")
        return visibleTrackers.count
        
    }
    
    // создаем ячейку и задаем кложуру для обработки нажатия на doneButton
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as? TrackerCollectionViewCell else {
            // TODO уведомление об ошибке
            print("Что-то пошло не так")
            return UICollectionViewCell()
        }
        print("Создаём ячейку")
        
        let tracker = visibleTrackers[indexPath.row]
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
        UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
    }
    
    
}


//#Preview {
//    TrackersViewController()
//}
