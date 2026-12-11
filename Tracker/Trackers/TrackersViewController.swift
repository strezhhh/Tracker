
import UIKit


final class TrackersViewController: UIViewController {
    
    // MARK: - Private Properties
    
    private let trackerTitleLabelIdentifier = "Трекеры"
    private let searchFieldPlaceholder = "Поиск"
    private let stubImageIdentifier = "stubImage"
    private let stubLabelIdentifier = "Что будем отслеживать?"
    
    private var addTrackerImageView: UIImageView?
    private var dateLabel: UILabel?
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        //formatter.timeStyle = .none
        return formatter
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
                        string: stubLabelIdentifier,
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
    
    // Сборка UINavigationBar
    private func setupUINavigationBar() {
        setupButtonPlus()
        setupLargeTitle()
    }
    
    // Настраиваем кнопку + в НавигаторБаре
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
        navigationItem.title = trackerTitleLabelIdentifier
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
    }
    
    
    
    @objc private func didTapAddTrackerButton() {
        // TODO
        hideStub()
        print("Привет")
    }
    
    
}

#Preview {
    TrackersViewController()
}
