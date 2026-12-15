
import UIKit


final class TrackersViewController: UIViewController {
    
    // MARK: - Private Properties
    
    private let stubImageIdentifier = "stubImage"
    
    // Список категорий и вложенных в них трекеров
    var categories: [TrackerCategory]?
    
    // Трекеры выполненные на выбранную дату
    var completedTrackers: [TrackerRecord]?
    
    // MARK: - private Lazy Properties
    
    // переменная хранит датапикер
    private lazy var datePicker: UIDatePicker = {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        let currentDate = Date()
        let calendar = Calendar.current
        let minDate = calendar.date(byAdding: .year, value: 0, to: currentDate)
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
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUINavigationBar()
        showStub()
        setupColorBackground()
    }
    
    // MARK: - Private Methods
    
    // Настроит цвет фона экрана
    private func setupColorBackground() {
        view.backgroundColor = .ypWhite
    }
    
    // Метод покажет заглушку
    private func showStub() {
        view.addSubview(stubContainer)
        NSLayoutConstraint.activate([
            stubContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stubContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
    // Метод спрячет заглушку
    private func hideStub() {
        stubContainer.isHidden = true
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
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        collectionView.dataSource = self
        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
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
    
    // NavigatorBar SearchController
    private func setupSearchController() {
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.placeholder = "Поиск"
        searchController.obscuresBackgroundDuringPresentation = false
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }
    
    // Обработчик кнопки "Добавить трекер"
    @objc private func didTapAddTrackerButton() {
        // Временне ставим сюда метод
        hideStub()
        
        // TODO
    }
    
    // Обработчик выбора даты
    @objc func datePickerValueChanged(_ sender: UIDatePicker) {
        let selectedDate = sender.date
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yyyy" // Формат даты
        let formattedDate = dateFormatter.string(from: selectedDate)
        // Временне ставим сюда метод
        print("Выбранная дата: \(formattedDate)")
    }
    
    
}

extension TrackersViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        32
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
        cell.backgroundColor = .ypColorSelection1
        return cell
    }
}



//#Preview {
//    TrackersViewController()
//}
