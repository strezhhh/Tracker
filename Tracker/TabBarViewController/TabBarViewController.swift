import UIKit

final class TabBarViewController: UITabBarController {
    
    // MARK: - Private Properties
    
    // переменная хранит название иконки ТабБара для кнопки "Трекеры"
    let trackersIconName = "TrackersIcon"
        
    // хранит название для трекеров
    let trackersTitle = LocalizedStrings.TabBar.trackers
    
    // переменная хранит название иконки ТабБара для "Статистика"
    let statisticsIconName =  "StatisticsIcon"
    
    // хранит название для статистики
    let statisticsTitle = LocalizedStrings.TabBar.statistics
    
    // Линия разделителя над TabBar
    private lazy var separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .ypGray
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewControllers()
        setupSeparatorView()
    }
    
    // MARK: - Private Methods
    
    // Метод создаст две кнопки ТабБары с контроллерами
    private func setupViewControllers() {
        
        let trackersViewController = TrackersViewController()
        let statisticsViewController = StatisticsViewController()
        
        let trackersNavigationController = UINavigationController (
            rootViewController: trackersViewController
        )
        let statisticsNavigationController = UINavigationController (
            rootViewController: statisticsViewController
        )
        
        
        trackersNavigationController.tabBarItem = UITabBarItem(
            title: trackersTitle,
            image: UIImage(named: trackersIconName),
            selectedImage: nil
        )
        
        statisticsNavigationController.tabBarItem = UITabBarItem(
            title: statisticsTitle,
            image: UIImage(named: statisticsIconName),
            selectedImage: nil
        )
        
        self.viewControllers = [trackersNavigationController, statisticsNavigationController]
    }
    
    // Метод добавляет разделительную линию над TabBar
    private func setupSeparatorView() {
        tabBar.addSubview(separatorView)
        NSLayoutConstraint.activate([
            separatorView.topAnchor.constraint(equalTo: tabBar.topAnchor),
            separatorView.leadingAnchor.constraint(equalTo: tabBar.leadingAnchor),
            separatorView.trailingAnchor.constraint(equalTo: tabBar.trailingAnchor),
            separatorView.heightAnchor.constraint(
                equalToConstant: 1 / UIScreen.main.scale
            )
        ])
    }
    
}
