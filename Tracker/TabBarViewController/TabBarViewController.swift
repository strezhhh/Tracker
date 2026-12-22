import UIKit
import Logging

final class TabBarViewController: UITabBarController {
    
    // MARK: - Private Properties
    
    // переменная хранит название иконки ТабБара для кнопки "Трекеры"
    let trackersIconName = "TrackersIcon"
        
    // хранит название для трекеров
    let trackersTitle = LocalizedStrings.TabBar.trackers
    
    // переменная хранит название иконки ТабБара для "Статистика"
    let statsIconName =  "StatisticsIcon"
    
    // хранит название для статистики
    let statsTitle = LocalizedStrings.TabBar.statistics
    
    // Линия разделителя над TabBar
    private lazy var separatorLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .ypGray
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewControllers()
        setupSeparatorLineTabBar()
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
            title: statsTitle,
            image: UIImage(named: statsIconName),
            selectedImage: nil
        )
        
        self.viewControllers = [trackersNavigationController, statisticsNavigationController]
    }
    
    // Метод добавляет разделительную линию над TabBar
    private func setupSeparatorLineTabBar() {
        tabBar.addSubview(separatorLineView)
        NSLayoutConstraint.activate([
            separatorLineView.topAnchor.constraint(equalTo: tabBar.topAnchor),
            separatorLineView.leadingAnchor.constraint(equalTo: tabBar.leadingAnchor),
            separatorLineView.trailingAnchor.constraint(equalTo: tabBar.trailingAnchor),
            separatorLineView.heightAnchor.constraint(
                equalToConstant: 1 / UIScreen.main.scale
            )
        ])
    }
    
}
